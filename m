Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798705;
	b=MQJNSLhcevhamGQHzXhpIN4xlVSN5BgpUXNx6mQAVpz7NE952wxAGL9Nldf8nDv6vvzw
	 thAoIuh9vZS+gAtXmDn1H4Hr7zj3gxeQR455Rs5n1Ce2etiL3OkJgCK1pkcTePa4m/L5j
	 mOsfic+kNecT4PlfB+3x49CXSrF+1qLWbv4mf3Yym/YxtaKMo6yJefpNioYPiv5ME9IyU
	 7RaegQ+EcMPe1vemDiNnkcpTSpBu57zX2e/7spfzR1h0EZIFYRrZPzVDKodEOv8jLsmcm
	 i5BwhP3Po5dY6jm3kU3L1LBVnqhbf82sZVU0hK/UhTBurDWoD+d+myrDXTuGQkm7tfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798705;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XryYJp9i16sulbDLaEJILvQOFXs91jSiir3aHgCq+lg=;
	b=NuRDjmChbMddkRHdUgNYJ7qApIYhiR+bJLDpL1S1c61f+KQeC+ZAL+9C5CM8KjnUTxT7
	 0meFkVbV/k2Nnkw7wP0D41PRoKOtCLAI7+dkrRRQIcpGvOV8ctjNjvM1kSOYfj9MKM/Wf
	 97sT655BXgNjDlaNyHNwxud/uF/XzQnK51ubLhIL3g1QEg+7CU11Q2/TFnmjGTBdFIPhZ
	 q43LfUIuKeNlI/w5bNUP0Yg56O5jHdljWmLJIj0p8HgS9T2gxVEJ6S1rqja4umK0eUDsO
	 eZN/QEUpHbr5dAd3sQtdED7my4VRvUqZI9YUan04/sf+pldtn4TwzRz2OLzWc3wC9og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClmSc60Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF2606A31D;
	Wed,  9 Dec 2026 06:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClmSc60Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E1C1F0092B;
	Wed,  9 Dec 2026 06:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798704;
	bh=XryYJp9i16sulbDLaEJILvQOFXs91jSiir3aHgCq+lg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ClmSc60QbZQIvCYitX4J2FPwaksy2pC2qEFEqscXi0csoRnnPVSVFPxdD2JAoC9v3
	 RPNdOdn0VFGrN6j4ga27bt4ne+dD963+1SYxaQeP9YfUxzfeD8aUsGGRrmKBOUfN7Z
	 lDdZPwPL6UNSoPzC233d//1dw95qTJfonL5exm+zGwGpRseu7DwL2SQjgQucE79Jsf
	 M4WPGlkVUx30rPZ29CQzIdCKkuEz1BZmOMl/6qoLgACDvCZ93tVXXI6QPlA3v5yBsf
	 IVj8fD5Gx0FMIs2scwvvUeO1tFtXSsaUqE6ezd1Fo/AP3uTfPPgVzkFy4LXtDgRzAa
	 IFwDkWXgaLMWQ==
Date: Tue, 8 Dec 2026 22:45:03 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: acme@kernel.org, adrian.hunter@intel.com, ddhariwal@google.com,
	eranian@google.com, james.clark@linaro.org, jolsa@kernel.org,
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
	mingo@redhat.com, peterz@infradead.org, rcu@vger.kernel.org
Subject: Re: [PATCH v6 01/11] perf bpf-filter: Fix bpf_link leak by using
 PERF_EVENT_IOC_SET_BPF
Message-ID: <axj471FDbAmg4ZoO@google.com>
References: <20261020205859.1080743-1-irogers@google.com>
 <20261022203003.1779152-1-irogers@google.com>
 <20261022203003.1779152-2-irogers@google.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261022203003.1779152-2-irogers@google.com>

On Thu, Oct 22, 2026 at 01:29:53PM -0700, Ian Rogers wrote:
> In perf_bpf_filter__prepare(), the unpinned filter path attaches
> skel->progs.perf_sample_filter to each FD(evsel, x, y) using
> bpf_program__attach_perf_event_opts() and ignores the returned
> struct bpf_link *, leaking the allocated struct bpf_link_perf and its
> BPF_PERF_EVENT link fd.
> 
> Furthermore, bpf_program__attach_perf_event_opts() is designed for
> callers that transfer ownership of the perf_event fd to the returned
> bpf_link: when bpf_link__destroy() is called, bpf_link_perf_detach()
> unconditionally disables and closes perf_link->perf_event_fd. Because
> evsel->core.fd owns FD(evsel, x, y) and closes them in evlist__close(),
> destroying the returned bpf_link would double-close the perf_event file
> descriptors.

[...]

Applied this one to perf-tools-next, thanks!

Best regards
Namhyung

