Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298340;
	b=0aDefMnGhsvlUNfupfX+1b5mfpSgsWxysdFjkerYjV1Xkgf6Uaumar3BE1Guspcju/fP
	 nkD2k7i9uMLsDReHaj6vhHUDFhhCw8NeK4n4NNNDLALmMuS72I/3Y4OYNkUnx93fMN2kv
	 S/7Fh8zRRQszo+7aRIvAxbVi9VB7GaQ8F9Nl62csJqgP2sy5y6614UZqZXnk/U22tOm8x
	 exsFwmuQGb9XxRHbB6ZLjMu1FYSU51HWQfbkOnNEImGJJbEMwWZBPi1JORzstq2/K85cQ
	 cVBhNFqda7I2x/XRlR1tOuT5ujTkOd82Ph1ZD3DgH7qV3XBY9bbdrvcIQGT7tytYndw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
	b=xQoKT1dZU7j8GbOOqPteScZyH2XLBkMDEV5MoLOjJEtn5eOOAuzrzRT2d98E1Y+6R0Zo
	 eaNElpqBv84jera0VAOK8z0jOIi+Jq3BPt6dpsolplJHT3d/VFckGYE2Bs+m4v0weY02T
	 P9MhyNSCaJI6ALqZfS5Td65dfd844oiOwcvIQp3X5DBWnE6h1R9+CR5yGk/nNi/iCFYtt
	 /K/OiR/R6ysQzGUdFYCKQXCLxS8uitxoBFtrCNMVN+R3JvdW4jpqKp+qVzEJN021nzU+f
	 Y33eQo3EO8ad0ccKVRy6m8dgBwc2ik5NdtSmJEGeAtW5pA1vZ8lCHaLBAADrkpnJJsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXLbInSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B5A606A335
	for <rcu@vger.kernel.org>; Thu,  3 Dec 2026 11:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXLbInSZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so493886f8f.0
        for <rcu@vger.kernel.org>; Thu, 03 Dec 2026 03:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298338; cv=none;
        d=google.com; s=arc-20260327;
        b=UudmuIB8fEO2As+pwZ6UcnvGX5MTiF7UI78FqUeh5Bnox10sRguG+bGt9P4DLezWGD
         iqEWxgefyzUrTFFhNwOg7iyBhxZimkj53Scvlp8aVgnrlxfd7i1LB5vg1kQ+THM4pK+U
         yQaOpXgxx4xyBGSRyBG64KAQ8s/2R9+irhAH1pJoQd28yXu3P9GvnYWjyU98qh9+yZEt
         gE2d5uxrRH6PDfDPtvpbOmYYwONzosfZjsGnz4ZyPjABTDESxFsehIMZWJzjmJ27TDMV
         y6lFZaePQurl4SpdDMb1u2xUM8ysU0z+RNaURJDlN4vTcQSi6qF07+8nyee/F5vp7dbw
         NrJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        fh=Uyvcp34hAWOdglQCylImsui+DSvx9skqen7fBAbwPGE=;
        b=RZYWu3iu0Dx3rgxdicIOir7EqWRnUteXanfouqkIT0tM7rVN12b0sM0LrMM3mKYfyh
         rQ/LpGXhEiDTRLMpnmHKbYg/L2qVZhdwEIHVJwaH5peo4NHwu9Xn4AANuFPX+ASKIOnI
         KJMP/mCAAtTPSKtj7joHg1ZJzeSgQmeZyLoIYAm2sc6fm20l0WaPRmrqXRaxnxwSwTC7
         lePOPR8qLSSQf5JW2Zgjf3G4xYq8Hn7/u8Qdc0Ea3sFiCMSrCvuc2oiikayC3F92mOjR
         LoZDWVhNhga/wtGMUMxz65unKnlRFspEjSG/whhEgSVlTHIT2kr4uyDYGmMGRRkxs+Kg
         9EWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298338; x=1796903138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        b=RXLbInSZ5g0crI1oR55Bi0asJGIWFrdCmVOPr7Zp76TJkSYuSv8Ep3z6f+8WvbhXrA
         Hxb4Oqts4eXYFOxYbBhChbJRVHzJW0mJLAXmq/JUCJD5u92ymrr5pU0ZJ5LDbqXaiCvX
         faID/joI9rFcjazojntSVA32AXSD1OAndTn67SA0Dredz6dSukqPSjJgSn+oK925R4kf
         KKki0dkkM6KoVRT/zuKjzYDK3X57pbNeYy6PQAv28AbVY7sdul8AodFSEM/+ti0GBNwe
         6fdM8Z/7pn7xBWNAQp5+HtiU644oxrbFrRSz6CR+z9mJplFTOUE4lfoK6wLASy+d3gg3
         PCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298338; x=1796903138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        b=L1vFqQlSsMLjirwVJE7lTG7b5g+0/MODJvZLb8TNSz5ifhbS3jYgt6QiTyR+m5HaPi
         ovgBUlmPktSWYKYPURa+KcmdIdUJDZOeRmwpQYk2xhv4O+GfsYcJZlF20NIhzEzEJcTU
         fE0InTgAdya23NslPmICb3T712sPqz5jMH481sHBRDEORx7PWqg8b7c6fAatNmoQpAh+
         Lu9X7Hy7KaXfm7ryZvzu7EcPliwyrEQQpe/RBZLX0bcduM9M81cHdFeLfsNSfLQwgNI5
         o5KN6OUM/T5tN7gerqJ9biMmmcOuUMgi3XUrMi9IZiachcNOhJP6FgzN60XZF+WHRsY4
         cWcQ==
X-Forwarded-Encrypted: i=1; AL+hErG+K2VYCYe49o7g3yycwyziJ++rWmJbxFknOOPQ7y1XgPkSmAc3PA7+XZQSY7wFohrD1oc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JF5BvvVdNDAccsMqNDJs33eNEV+6vapiCZEsWSo6RuFefFZC6
	KM+uVGX69iecFdiU1AfvxBALPYs1a51bHsDLxEBo3nK24JL1UC4l/ACnSmpNu6smadngrE5b9/S
	2Cui6kC6ZoOhG6+16/WJNRKSs6llCmtyzYpux56T2
X-Gm-Gg: AZFdTZdCwmQ6usXHaF0htnE8Kx2V4ShkUwUT4Iu4777TFXc1M4w0njegEx3dnxaX2T4
	lL/QKH93Z+QIMe3eV7bTR78IuYWgWWxYLwVPYRy/WbuJsMMFuFVTmhGVcK94+KHDMfrh33eCMbV
	+GJ2iwp6AIuxC1hQrJD7nDWEoYCrvzb4zsxUjSjmsaaz5e45n4a8QmZbIqC8QZk0/AI6MQTR/PN
	P+2/SlG+INvlQ/81nUCBQFmkuLHVYvdBzN2FuBidPP838kiggY61wS9db/fpFdwAG9fERKEnWjd
	2PL5X4+1QvRf80zQBpm37/qlycGilsTcDcM3YmuTRUton10x/otO2tBJNEV3QPFg+Ld/I/lPmiZ
	Z6mwAFPfEQZS7dmgDLM5kt0l0/TIoJxsH1yjT3egxMtAyDJO0PE3nwDC3GQWlNxjUOeXn/zOq/U
	UjXSgZN0MMywI7V0z6zJMTF/bh9EUb4rl+Bg==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id
 ffacd0b85a97d-4cffdcd6b0amr2681184f8f.31.1796298336304; Thu, 03 Dec 2026
 03:45:36 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202113914.1660411-2-phasta@kernel.org> <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net> <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com> <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
In-Reply-To: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 12:45:24 +0100
X-Gm-Features: Aa3M54rtbwyS3e8mmb9W4tE_zOjB44j1Xx7GgqhfCLlVhoPG2IUun3UV_pcW6ro
Message-ID: <CAH5fLggbfw3xGePN83D=RRsASg341ob5RFhm6adpsK=fcdnqww@mail.gmail.com>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
To: phasta@kernel.org
Cc: Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, 
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Yuvan Shen <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:14=E2=80=AFPM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> > On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox=
.org> wrote:
> > > In C we spent years explaining to people that the compiler should
> > > decide what to inline, with only some exceptions. Yet for Rust we sha=
ll
> > > decide ourselves. Why?
> >
> > We make exactly the same decisions in C when we decide whether to
> > declare a function as 'static inline' in a header file, or as a normal
> > function.
>
> Then why can't I decide that foo(), despite only consisting of three
> lines, is a slow path, unimportant, can have its own symbol and does
> not have to be inlined?

Generally, the justification for adding #[inline] to Rust functions is
because the Rust function does pretty much nothing else other than
call a C function, so you might as well call the C function directly,
if there's no additional meaningful logic in the Rust wrapper. If the
Rust function does have real logic, it's a different story.

Alice
