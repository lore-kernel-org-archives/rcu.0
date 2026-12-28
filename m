Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478082;
	b=rpKpHypGJaL4bSsfSQlJK278oYpNq847MT/t1DseBts7HNkyzgyaFupJo+wEuEXzJRxY
	 O1Qym+UWp+FfMC1gPnvD2mE1b16RaXB41OveZcvInP47TPFmDAV03ern9ttmrBvsoGILh
	 0rt+5uxi3YmBcKDLMFsQgBd3s+rLKTVcayP3Hj0ocepNrab2bB5asWBZOpSATxyjtYvgR
	 FrPNpwf1QVaOju35Y9QkrK8X2R3ukTkbDKSuGg2VU0L/B3AdjNAq0g9F5L+vdSY70pEm1
	 P7+YziARntdV54qrP5wCUKWNSNoXtnaDETIahFuXH4txgJ+rA60wwK3MtfbhkOyz2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478082;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=vywMpTJ0hMgxU+VYaEtq2b5RSrcCsZMW9XWUrmnKfmY=;
	b=bnOMy+Y0mjOt2rHlj8B1CQz7G+dLgEyGGGU0NaIbpmkX4sAzTv67828ZzPT2jKXbTu/k
	 Dpbd5kdfNAHETl/uPh6l8q4NieYiI3R9S4WOSjoFsI0/caExbZ3pqcJNqULw+uYh4MJC4
	 Shbgc9PXAgEyzUyM9P/ErHCjR/HZ7TQNVzl7yzehsXVPK0MjovzM/Witkkzyy1x3EPAhs
	 XFI9j4Fcv2sfHe84FUcadqdQ73q+IzpBx0QpgItPwBUnFCqW92l9CdhfFezTEMLVISGvb
	 lz+Xf79/TxQnfBdiYrs1NjlfcPtZM3Pbrje4qgqEaHHffdqs6M1XwG2Y4Rg2PG3B4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF3Pkkn0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EB8606A31F;
	Mon, 28 Dec 2026 17:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF3Pkkn0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16041F000D9;
	Mon, 28 Dec 2026 17:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478082;
	bh=vywMpTJ0hMgxU+VYaEtq2b5RSrcCsZMW9XWUrmnKfmY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MF3Pkkn0Gt5fs25ir84xAwhHTQZCJOiB5cFyr0W1jnzZ1CWEWkmv7KWI0HHKPcLJ3
	 Nbx/xkFXiRoIEaoQlPpJfsT8FYH1uBYOL1wHFnE4rTB4r9qBBreW0CC2SYkecViDcb
	 y73XTG9JF5c3MPFGgonjm+D8xMbRin2Em5f8LbIoH1ebssenV1szQkivgElN35Uyci
	 Sm0oLnDrTsTl/Rv+xnK97PVQywj4e0Mf7p/nJdDGKfCpAhhi1mGegUlyZMJrNGG74w
	 rhxfsifDupg/xjlE6HjV6uTaFm8XU4LieFLEp3FSqAo5Jc7LeEjIcI8/rwIQlBDUr0
	 veIOcfZs4n3BA==
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 6/9] rust: DmaFence: Replace is_signaled() with
 status()
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
In-Reply-To: <20261222101534.620641-8-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-8-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796787.342738.9374628260388603171.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:32 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> As it turns out, our dma_fence abstractions lack an essential feature; a
> problem which is partially inherited from the C backend:
> 
> Despite it being a common pattern in the kernel, you actually should not
> just check whether a fence was signaled and call it a day - it is
> important that you also check whether a fence was signaled *with an
> error*.
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

