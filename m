Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478051;
	b=2/KPUXwNoJYihlQcMXwW5v+uTxYVXJjZg0mP2jD3t4JDmSMelaHsqBgjLFOilU9G52aj
	 5HZAveny0/vz9DlwXWLfLryDU+oT9KC3HYE85Y7blr/cN5tUXJ2Dxz16aRNIJqS62DSjn
	 co/A3yzqhbMoxPrBvKxEVSe/KcYKczhrZ1cKdKaqbYCmjuy0fb7tEKP7CFgbpQ0Rre/Re
	 /ArMRMuZEac/qqwfbBaf6BOdgXG0WRqB1idGc4/zQacmTD7Ywj+JRC3Rbu0+JLDooZUQG
	 pYVH49erDmdyREnDnyMl2b3Sjs73xQ/CGpH29SzHXeQN18ISeaE6BR+bjYPq5Cn6ifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478051;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=TO+F/R/HiEzAf6ZtcVAm26n5lhwk0s2jc2JL4PgtrV4=;
	b=if3iiUJjFkfBz2Np615FRzoTAL3P6+QUNeNxTzinUnGi1oTZZEkHK8h0kmIfhMfLNNnw
	 8cZll0zM/F2ZZ/81KSi+3IQbPX2IG+/IQm7WTATw0RQBZujAmzQebEAzd4NuYhavQuhAa
	 XjkYnW2qtSKRZ3xihAzMuE8KT6bw2NMgw1NSLdUfaFPKP9pKEZzbPwmlJAxBpr7eyQfLn
	 yBIdx9lna1mVO42HajMkZOi8uGaKeHCvjeyJixz7iOmEJu0X7MOw/UqvaNk2Y5qbsRvKM
	 3w3DnhApsBCxYU98BoPskM1TaVXl3W0D1mODs5SgAX/VQgLP8wu0UqRIRKyuRmIsuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlE3sPF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE67606A31F;
	Mon, 28 Dec 2026 17:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlE3sPF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62441F000D9;
	Mon, 28 Dec 2026 17:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478051;
	bh=TO+F/R/HiEzAf6ZtcVAm26n5lhwk0s2jc2JL4PgtrV4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XlE3sPF4Xuvk6pKkCRFuqPVCTGKh05VBzsOvLAi0JDI0xRRNPfB4jSZcAMXpDaZBQ
	 h/sdEKi9m+hwXd0fWZP+sS+ZPOpn3n0n5kEGfZTXdfaMRd8BBaxuiCq7x3yCH06rgF
	 xtg0HfTnGl8ubLweJ7DP1ahRYyNPh+soxklo92KqEHLan7hZoML7lyr0ZtIPnr9kKy
	 3sipdHEbY4qwJ/11F1Ps5zdq0LXteJ57urNfgmDx84KzKZC6T/Nd7iEU/iLU0n4G8Z
	 WgU4myvJGdi3CcL2mZ7ijxhM74YmnZeB1EZhTezo1Qz04mdN4X2i5r6jMwKMWKj0KP
	 ZWyzOaBGaqkPA==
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
Subject: Re: [PATCH v4 3/9] rust: DmaFence: Add ID accessor for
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
In-Reply-To: <20261222101534.620641-5-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-5-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796785.342738.7380354797551231555.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:29 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> A FenceContext has a fence context number, which can serve as an ID
> field. This number can be useful for owners of multiple contexts to
> identify them, store them in an XArray etc.
> 
> Add an accessor for fctx.nr.
> 
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

