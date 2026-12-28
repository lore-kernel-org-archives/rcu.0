Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478032;
	b=b5i9L1k32Pvn0vmmdo7KfogwRrJTU8bqh25JVCbakpw4hc6dUdwGFj0ySPwqGpyPSud3
	 uoAnfIpvVjB/BaQmwKk661TAp5U6Ra+JDJrR+cXYSwwSl8E8hy0k44sok4dwJZGngwuAB
	 D7HIs7MuYH1GJMkb4d3WyuoIE8S5CiUpOzsjs82Wgc/Ek+KxmAi+UctEUgLtkAvUmzVde
	 KDtkdUn+y3/oStw+OBgvfKQqxvjdGEW0PODMwjjBKyU7TjiKwP/KcPS0F5dYCOb9GF3jK
	 J6Mk8U68PhrOKZJAzy6Py9o0armwV1MspNhN8UToxlPZrAUcPPhUnMxICEF+uBi3IyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478032;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=PjYEm1zuZMV44rN1stsWGhXFfOcrYJwxQUu4N2e0XSU=;
	b=sLwGbEdZgZLMUqNYHgD8kbBvIiXJQUSWlTy8TAqNvMWe2pi4o2pKfdC97ofayaoFccy9
	 K9HbWo1EFEz0xBAB/8nTGqZYoqpOafWmNQ7R6QRwuLUP223kYTc9n+miafGO9/IGLn0c/
	 ReP/UZaBxv4jSHMTjh02FU4Kx0v26Vx+R1vVl8bKPZjwoaNb846Zp3mgt7Hh+ixjvzIsz
	 Qt0Mc9KKsUFWrvnJQsHJ66Y4+NFQKEY5e1OIcYtOE7c9aAj5KuzgiwLwI4PdYeZKpwUoI
	 YWzU5HGiBb3lmxzzybDpnaNOeLiVIj6CXzRqjVdli6OP8eSk9gKwKLiyhq7waYabdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6uh9gNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE74606A31F;
	Mon, 28 Dec 2026 17:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6uh9gNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3101F000DB;
	Mon, 28 Dec 2026 17:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478032;
	bh=PjYEm1zuZMV44rN1stsWGhXFfOcrYJwxQUu4N2e0XSU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=A6uh9gNtZ+SgQz5oYFvt0oQgIwVRjeWVrWlWYB2u+5bZ0B3lxFJEKMik0/mgt+piV
	 yo/QDWPk2tuaiLbAO0BwUutJv/6KLmy7jgeWEvdFngQ+kQAlOKBljjTz9+lBenr05/
	 wNDzHEzCnA3cpNzi5HcM+VZggLE/HxgTlpdkJkY1BEWTKAKCTMy8VxpocPhxCoti0B
	 Rzr6BayMfDDCXtJU2S2RjllYHPwhl3u13RYZ8oeOW2sM8Lkg9hkSWCUk7RWXRYRb8A
	 x79LJI9foqrtswqcIYg6rEZYjnJZUb0vBJOsmN3hVyKdcD1M24xX7hp5VLnmXCzw3B
	 Fful2jt5UaUtg==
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
Subject: Re: [PATCH v4 1/9] rust: rcu: Add RcuState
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
In-Reply-To: <20261222101534.620641-3-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-3-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796783.342738.3959101718667351475.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:27 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> Currently, Rust's RCU abstractions only provide a full
> synchronize_rcu(). Many users, however, only want to wait for one grace
> period if a specific grace period has not already passed.
> 
> Add RcuState, an object identifying a grace period, and implement a
> method to conditionally synchronize for that grace period.
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

