Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478041;
	b=qornmMRaU3s3BvqjmIk/lygAA4R34GiVLisv58lSKW4zWjk9mfMJyfPCa9TcEJx2RfFi
	 AV3MonQDF+siYubX1rOFtdwCwth37I5T+wc2Tu5n1ua6NQfLvPiMEaAeAWRQ/e0fo/Zbh
	 FZppWC1dQ+QKvcnUiqTzWEBWR70FrozZ2dzssGJChbe0R/zVR7VTWb4fDBlt3nv9uBGb5
	 nlWQhC3H516aDt6d+IZNTGDDtIpDxBc6PJRii9FDH/qmejk3byCqr6r8nZeD7kJk7wsIx
	 FRiWsnZuBTQhfCjHy88dtCBNOJb9GSIXzmIqoMPKKYNLF1edQOkyO9OXy4Lg8QmE4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478041;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=cAmDwS1xFbjfbh0Uy1KYDL8Noznqipn1DG1OdChe37g=;
	b=0YDQ/L3BHo5m1fd32t5mfEsSv9BqVsRKe9deA1B7WFccFUOxNvLJbgcPPTvKJqp9uOBT
	 bXoL8KWtkCbjTbUNuTeYHGFF0Tc1/1j4FbrofuVlZDJTZE4JAv6G/BWuLx/ZW4YGxssxj
	 WuoEuCMjVyxU/wQ2L14LrWH71Uzb7eighOTnn8Hy7YC2IwWDYRcCPftaEDtb+9gtnJQJI
	 44hWWbjpypq8vzC/LzK68XU5DPJyugnOB0/RWhPz4g2oMXhHrIf1qdzBvHqxzlKVBztha
	 AokZ+pLHEKp5ZS5hAxYvzMGpoBtWatyKDvaUutPmlzVn9fIZH6QzMoh7yCe/pDqeRHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fa9KUk5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8F0606A31F;
	Mon, 28 Dec 2026 17:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fa9KUk5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66501F000DA;
	Mon, 28 Dec 2026 17:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478041;
	bh=cAmDwS1xFbjfbh0Uy1KYDL8Noznqipn1DG1OdChe37g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fa9KUk5bhTc5Y0mUGteP1/tuBydGYRpqIQv2Ab67QdaBgifminVGtqYLfm6gS8Ptb
	 IRBCx8/7K7VpsDlzUIh8iIE+ObHp6Vi/gbZneP/oAis+kSgsktJ7Os+42lDJPZIBO3
	 8SzORi4B0Kdcrvy+l5fNWuWA2jPoXuvYpEIeArJWsTF0Uco6YYvxYZLw10+xOKfSc4
	 UTkIbap5wjZqmKH8GFXhVkvMu/DmcaufZ/XeH/8/Lv4ffQ7amOYAgAH5ZaLZLrV0q7
	 k2zSLHVanUluxJrj3oKaY0M3ddZjb0N74T8wXvnWcQ092GVXHLffpv9uffNXZKUCqs
	 WrJW+wBnfk+wg==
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
Subject: Re: [PATCH v4 2/9] rust: DmaFence: Implement Deref for
 FenceContext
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
In-Reply-To: <20261222101534.620641-4-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-4-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796784.342738.14758976722833113629.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:28 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> A FenceContext carries data, which the user should be able to access.
> 
> Implement Deref for FenceContext.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

