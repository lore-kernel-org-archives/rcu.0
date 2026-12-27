Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368503;
	b=ZKooOAlLmO7Osdm7+vaJIHkTI4ENb5QjpM6Azq/HHNzsXOGkCiZ21RhFrAXx9FHSzOKW
	 dnCidxiTSj4gHH1ykDgIRuuK3CVl1EMNpSZlTkQqj8CHaPOsU+9TDMjE9gwNe8+oeNd2G
	 +pwDW5bMF3vqDzY6RouJN/HJcteCfIb99mncjnj96fht90Mt/1JpT0gDpO7p7lJclya5y
	 LloCpLtJzJjuWaS2KBQeUbBJhSOhDekNR4a8EWfX4LRQD+8/uPZeeQd21G1maD2nk9H7a
	 lAagz4BtSAGK/we18AkqjQ8p8hUdRzPcW8YIDCuz5Nmogs0wRHx0SFN08zNJS5cx0xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
	b=PpsbzwbICZVUkeP2IYspAw7cWwnWmKOw3n+lDYPQFGRm8ppnvSr35MhV9Si1Zeup250K
	 xlgvLoJ3CJAznkzOJYcJfDjWzcp4AqwMeWmbk3ed+6oD5kTJXFRLqVsjo0qOTRnUhRALV
	 qfbknbCbfB9y4cgww5RSX75F1kAUFaQdfQB7NXVzXXcU1npEPgX07JUYY4ErHs21SErxB
	 T3UL9e+LxbTiFKT+DXYWvVIs4VtzK+Dhix13HfzTpP07de2aG7+eY98XsQiMozLvhPjND
	 s+Ul11V7hzBHVEnyqUQVwQTpm9gZeluWAWefH2PJXCkEkWbb6//UObd7Np0koAxYEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z47FRzEU;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5303606A31A
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 10:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5303606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z47FRzEU
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6381425c88.1
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 02:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798368502; x=1798973302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
        b=z47FRzEU4soGCEHs2Xfy0Nk6EeBG5lJsCuVOBO2unSJO1NDQKYs2rdTZY4JQ1emFZs
         Hafmk3mHi0ZLJyQcN8+BLDvzsPHVgusXgU4qSYtCGXeLsO8gPZZPYyKyE0YiOxUjbspK
         dY70rJTPUFAVLG96OQ9aAaZJi1jIbdVuBSBryzhbWTV7l7y2NLR2lvMUJS6mE0q9uxxR
         OWg5zvsU0HrQOwxYql0yv828gfjG9MQPzLw+6TtCr7poM7OKiTiecB21wT6/cV19vj7T
         78MoMk5gu4uQg8R2vFYlGDMdDoD4APerlxr7R5cz++fzpp9d6LCmXRFMY4UV7yeSkKkT
         Kp2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798368502; x=1798973302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
        b=zm2TULfDWD2Juzg0zeDW/eTTmQK54uEryVPEr/vqDye4NA5L8C90AnMmNgYzBxQmH4
         Jc2pJRl3VYhx9UjjsCIz5b7YEuN6iIeQSM6zZd0TS7aDJ/f7tEVJWsR8Zp/5U+UrDxg7
         risnBZCJfpahEvODVoGMexg25UbIsiaOzKiYC/5voNqm0eVTP6LaeurtJlh0Y8IfUsiZ
         O/JBhpf5+Z1G4uQhc/fvdwMLCXZmq3dFYybmpd+/Ojmoa1fJvjAurg0hry/gsRmhovx5
         vctnIBnHPxj9VZNKh4OTwew7iHUHrbyzd9ZNi5+WPMJb08krlsSHCRllJ2PA037/KYSW
         b8yw==
X-Forwarded-Encrypted: i=1; AL+hErGXSEf9OpjD5AWsB9pMtlUJwKSHnN4TyoxXY4KmHsnJkwN0n4eqCTtSm9ehI5veeD7ArIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uExi29oIMV8SsBINb86+ycdMFwSPf0CmFeULfsKd4xFXOpbmxIp
	wQwlcWqq6UuSEu13KPG1qsDqxtBpou7wqrYUA5QDhyZitzNqvLV3nWoH
X-Gm-Gg: AZFdTZesA2PNeEAdsCeABMzGP4Du1Wzi4mZZxGKqBOqu3Tddn1w8ZPv8hvOvyTawjeP
	xN0tdLOe91F67F3SzFImeKJYhxpP/keMOb+NO391FWphsspnTzazvCqFxvUsqkpx+n8yCviocGS
	Wecg1aaG9wAkDXGN8N+XV4Xzpa3X9KbhjYSz2Y5w20wI1jHOMIjHKhJ9rXSDRvWSLv2D7SZNRgv
	u0cW6T3nsbe5KQx4cVRNCivxO+GsH0MYHvYwBVFmD7uhQu01R0X+z0g9bP4xEKk5Fdv3JQ0Mz7M
	4TDM3t1wkow7yijC9Z9aNH4VOk3SLKtF/onW3x1w/JyEnO2p4M4XvnJMaSAZUuMm37u1AycDS/d
	sqrP+d/xxQGP/soSemss6VprBaSIS8dB9K63mSI++91Gg1uJqzS3Mue26u3kfsDAQihDJNeQ/Yo
	Fr88amQsZmLiIB9cJSyIiOV76+Cprwmt5iL8TgGvHYhA32oaDtie1D+yyVwqlrrLjgA10fe6VIh
	W08I0son3BZNbgi8a2zVuGZd0NLk/Y1KTYh5w+/L4Vi8w6dFlLcpLnfYStmlZwibVY76aonQcyU
	ovHLtJDAtHRz/GakVPiZBtlY+S0eC8iNwn1jyBsxVCEUJcMKI0rO0ow2ZqL4M6Vh3M+9B2IUi9N
	fcpsplFzDB8/fFfHDks+/rDxyhZqKMwqFRHSPwrv/Zw5+zczfbSz2+TUrMe9pYv8u
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38b1822e6d3mr27239461eec.11.1798368501255;
        Sun, 27 Dec 2026 02:48:21 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm32115470eec.11.2026.12.27.02.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:48:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Philipp Stanner <phasta@kernel.org>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Lyude Paul <lyude@redhat.com>,
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	rust-for-linux@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH v4 1/9] rust: rcu: Add RcuState
Date: Sun, 27 Dec 2026 18:47:57 +0800
Message-ID: <20261227104805.3325220-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222101534.620641-3-phasta@kernel.org>
References: 
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 11:15:27 +0100 Philipp Stanner <phasta@kernel.org> wrote:

> Currently, Rust's RCU abstractions only provide a full
> synchronize_rcu(). Many users, however, only want to wait for one grace
> period if a specific grace period has not already passed.
> 
> Add RcuState, an object identifying a grace period, and implement a
> method to conditionally synchronize for that grace period.
> 
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>
> Acked-by: Gary Guo <gary@garyguo.net>
> ---
>  rust/helpers/rcu.c      |  5 +++++
>  rust/kernel/sync/rcu.rs | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 42 insertions(+)
> 
> diff --git a/rust/helpers/rcu.c b/rust/helpers/rcu.c
> index 481274c05857..570ee76b7247 100644
> --- a/rust/helpers/rcu.c
> +++ b/rust/helpers/rcu.c
> @@ -11,3 +11,8 @@ __rust_helper void rust_helper_rcu_read_unlock(void)
>  {
>  	rcu_read_unlock();
>  }
> +
> +__rust_helper void rust_helper_cond_synchronize_rcu(unsigned long cookie)
> +{
> +	cond_synchronize_rcu(cookie);
> +}
> diff --git a/rust/kernel/sync/rcu.rs b/rust/kernel/sync/rcu.rs
> index 0daa1ac87d81..ca1bd6e1d6db 100644
> --- a/rust/kernel/sync/rcu.rs
> +++ b/rust/kernel/sync/rcu.rs
> @@ -86,3 +86,40 @@ pub fn synchronize_rcu() {
>      // SAFETY: `synchronize_rcu()` is always safe to be called from process context.
>      unsafe { bindings::synchronize_rcu() };
>  }
> +
> +/// An RCU grace period snapshot.
> +///
> +/// Useful for waiting for said grace period if necessary. If you just drop this
> +/// object, nothing happens.
> +#[derive(Copy, Clone)]
> +pub struct RcuState(usize);
> +
> +impl RcuState {
> +    /// Create a new RcuState. It stores an identifier of the current grace
> +    /// period so that you can later wait on it.


A reader could start after the current GP started but before
new().  That GP needn't wait for this reader, but
cond_synchronize() has to.

I like Gary's wording from v2 [1] here.

    /// Snapshot current RCU state.

I'd also drop "said grace period" from the comment above
RcuState.

Thanks,
Kunwu

[1] https://lore.kernel.org/all/DN4G16NA0JJF.QCQBZ2S4U1GZ@garyguo.net/


> +    #[inline]
> +    pub fn new() -> Self {
> +        // SAFETY: `get_state_synchronize_rcu()` is always safe to be called.
> +        let cookie: usize = unsafe { bindings::get_state_synchronize_rcu() };
> +
> +        Self(cookie)
> +    }
> +
> +    /// Make sure that a full RCU grace period has passed since this RcuState
> +    /// was created.
> +    ///
> +    /// Executes a [`synchronize_rcu()`] if that's not the case. Thus, you must
> +    /// not call this in atomic context.
> +    #[inline]

> +        // SAFETY: This is the right cookie. The function runs in process context.
> +        unsafe { bindings::cond_synchronize_rcu(self.0) };
> +    }
> +}
> +
> +impl Default for RcuState {
> +    #[inline]
> +    fn default() -> Self {
> +        Self::new()
> +    }
> +}
> -- 
> 2.56.0
> 
> 

