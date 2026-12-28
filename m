Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478092;
	b=lXjwRxjwFmCaSAT/76A657X7m/XBsVzq2kQBeTSEl5FRS2za2zf+yo1eZWXEMHbTxj9v
	 uDi5jz1JqYkmAZkXayQlZCIonrGdDtsrHxO5ycVmXhfyF86xex7Ocgd4ahY12LH/hl5cf
	 l+oCgvVi9IgIkt8ypWbghmkBbMRAsXeDqlJPX4oBRIkPW62qMbpjUzCjnrfLlcSM2PQvz
	 XKhcux+GP3lwEaPzr9m6t+FLtpehr//y8twEwzA2XFyGJlB5FcHgbo+pvsgxC9LKrBR4N
	 g9Va4Qmf7ZEwRw2cvGr4XciJrWC2ItP2zS/66wdDZVEZ1rYqrkds+aWh7E+If/ihOrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478092;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=zNr28JnUfDhJaHGzkaI2V+LM1chSc96r8X5sQKYKbsk=;
	b=slMlxJB3YER3pJf1MSBWZCbBakrqj/tqWNlWQwWcakM1rQ9X5s11F0qkb7eX5nLWUVQ8
	 icusjTPQYJhff+tGS1Fx1lex8LfkfNMpnKY7czYmDTWYJKC6BzTVvTsFP+cIkd8BGYZqw
	 vWzBXtMuexn37s0I/d3BzzFNigkBKlTXl/YxJonFhjmyepxz/DwPICKR+yJHgiGCgeufN
	 XWGKetYqmeC9F2QmHaczX8HfOyPebwPwO8zQXZoMdz+yGa/h2svUs1SI8BdBZSuFYyY1v
	 lgKxKsiVVu4bdDIK5SX+F1HV+KL3T2iF64r0hH1/DnwR1a4uPJGs6U6X+OTjMmJBMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9+NtRhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BAB606A31F;
	Mon, 28 Dec 2026 17:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9+NtRhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03101F000DA;
	Mon, 28 Dec 2026 17:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478091;
	bh=zNr28JnUfDhJaHGzkaI2V+LM1chSc96r8X5sQKYKbsk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=L9+NtRhQqfUHtZv9UcEJWoal2lHYN799Ukd/oGiE8BSpuhwxRvn/62gdJXLJVs80I
	 NVyw477sPmXuHJSRNi3RYLi7btYMDAEBLbEJDh5mOIwqopY3Gx+peewgKouqV236IQ
	 2XpuTV2FjgRpMIY5DDFkjz7QqtVr76VzpmBCbjM4j+TRdRayRpQRWZrZnAuL3QaxbN
	 FnhiPajHF4hIaFX4w9gZLK4tT+l4UevO1F9c+IrHHayrdLWtVfvJGzcd8m5SuCcRnP
	 RUin51W2yBxwuSOcmFwJN7d9VoVa2LmJXX0xfOsuJ5Ao9XB9mL+slkun22IRwOfDQZ
	 siRZA/JziXYkA==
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
Subject: Re: [PATCH v4 7/9] rust: DmaFence: Pass result in callbacks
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
In-Reply-To: <20261222101534.620641-9-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-9-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796788.342738.8505115860069168029.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:33 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> A FenceCallbackRegistration invokes the on_signal() trait functions
> specified by the user. These callbacks always get executed, even if the
> fence was signaled with an error. The user must then be able to react
> accordingly.
> 
> Memory ordering is ensured by the C backend.
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

