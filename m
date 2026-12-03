Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294484;
	b=Wn9tZpX2lFdT4dbgTPF8grFPY4LwzdAbnRgzDHQN0k9rBNPVKdFNvgx1ELNgO7WquQar
	 +GlTjkIDHid+aZzyxCZbHFm5ppRCbQbKThQjeqPXFBMaGKE1aO7w+3HpKflHaXnOpPhZX
	 EMVvEjOIXFWex6SXtjof2SzoV0glq4FIj9iSUCB9tlHgFkLHZoVe6oeob/+UVnARg00Zg
	 lRinCtinq6ogQngprM+0Nw2l09m64pLiGCoNtsq9eYH23x5znQ/OSlhT1Y0sapmkYMJ1m
	 IdPAxezsBx2IhNJZuDh4utl8x2SqkQlLSTGT+WWouBQMpZ6lZAQdZPHx+PszC+Z/IWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
	b=Zk+JvhZ/4hYvtqN5LfAG+VFqgniOD9haFH0OBm0p+Y6C/gOPyWJeVRUJt8cDGY/7T8JK
	 z1P644oGYUw5/aG4+pR3qFxrskyPHPrVhA1TvVa/0+05r+jpgZ+141P91wUa8++P0eCZU
	 DdpFAexoYqVkfBKB+PDfVJcVbWb/PbWrcvgkJE2dM8Mo8PjhAiZUtQMnl+yyuDLwhPxRN
	 JkURx6H/VDPOcdQVN07f8VpGHpsoOpzdlx4mF/DDBsJoQ5LbrEEwh9jZZ8v40BIF6bogb
	 L1Y3YxClnLgI5zcSf6CrnkWP+FR9lOebDOrakHfU5r5NMffgpgzNgnO1kUDaTpSTH5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mibFhk9y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671F0606A32C
	for <rcu@vger.kernel.org>; Thu,  3 Dec 2026 10:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mibFhk9y
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so116545735e9.1
        for <rcu@vger.kernel.org>; Thu, 03 Dec 2026 02:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294482; cv=none;
        d=google.com; s=arc-20260327;
        b=dwWd3Srk6/gt/+Tq12F+8A7kdiIdKKK6rXSAd3AOsUeFtTjHLRmv8voNISaIpu5fak
         U4qsFDjB4djJ/YnJItINKO9LLMCrWtV6Cg2mz67Cf+ouZj12Z8aYb0COAYrdEoJlcdPU
         m0wnUHbOLphJLcSR4uY4PyQTx5IWpNxrLev9tJ0ISTaNOIgJ5eV9hhF5fl6HYSvkeUoO
         RWWGtI7smPRvAI29D5JVhaq5oTaWAFq0+Et7CDvFmJt6DUc0JHJsNqfaBpuCfwGX7+iL
         wLC/ytQZHFzUnEuqWzi8hH9gTEqOXlaMeJPXh8HR194oBOxcGJtyHIYkSAEsi96uMoJv
         qtpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        fh=Dzg6Z8qeMbwhHsaq89bG7m01rVL4qc2vSbeD7rHZ+00=;
        b=Em41xUCDUSY3R47IPL3Q+D+OYKSsLPLipfcVUk0NjmsepKo7A3BGjiTKVsV2gm2fmS
         iObzzPboeebeMaLyfbeYllrBPsaISaEbxPcNbHYQqhKR2Xc2ba1tI0gsYV1ZxPQTd+oM
         XDr0e7ZgfUbQ5KY3Vz30aUyQp8Rnn/vsYtrd02MJqesTcz/VVIAOnKiO1TkrSdawTo48
         JyiPtRcRUQGLkJhoSEfOGmDTzZiXg/GbFtuGV88fQmVq9JMpuQcfbsrubgDMcepr+nVx
         Osc60rxt1D6GIgSVbxLozz+/Yfz9qFCxNM6O4FWMVQ1bX6nkrEsUGUELOSJqEb8vJTMQ
         UkGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294482; x=1796899282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        b=mibFhk9y+IwoWl/yk9lNBGu5AezpNxS0kx3rL6zzyFh0MU7xg7oU7Zsxpg6DXW55Sm
         G/7yKO14NaJKQGGKP9G1yHWbPCZnXI9FJj1xlidGHWRREYisE6QYFE6bM4bhB49Jv966
         pZUPuOckoqzw4er5Z6TjOh83WjCVF2reShRNGZfvhJM+ALVX00BSfCB2crhQ4Kq/wDTO
         l24nyqF0vq09x35IskEBmJibw8B0fXGF/9jG8eyiXvkYi+lragrI5GHCw6CkXREWryHn
         kL2PnMmtk/5TR4zwak4XAvp2jCZViHFZZL+NvtgV87R2Z2HZuop99M+U1ocWO/SIvaoG
         kg5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294482; x=1796899282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        b=y3nFzlKTXDz9zQYLoSOCVdo2gVONo02s1NwZIHk7s2Hqmx7ofzyaCJV/qnv0+b+JEw
         WfqIVIjI/ToaAEKpvG+V35g1CC2iTunMTJC5cIBE9Tw6S0f2/ebn21nbZXN7RKKuO4yq
         anZAcsCoDvlrtzt5ubuBsm2nb2cxcMGJcXIRu2SV4GFBCP0swsCmUhhToWZmqQu5NTTT
         FObNhOjdLEtS2LVDfkhCWij/s0dyHa3l07ro7HZRN7+iu27zG7oaQxrSgoeNOFosaZcF
         joooiIENAgUn9vt8oyzDgXD34DGm5rAuS/dYsFrP7HU9ehwVOjDzG7zad/dvvYAJHANn
         oWlQ==
X-Forwarded-Encrypted: i=1; AL+hErH5MJAPwRVuhhLqMVpHtEeR0qn6AZK8S9qc67VjTJGaP7p2znFlrxWCBywq+HcW6hzL5YY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ij+NpjNMQHaCuW1jDhfEimnwoHA++hXzpxq4Z610rNMUnyOPY
	YjOTWJ5sOpxHp48Xmv/q40LkFjPDscBJqA6uvHLS70eUkPI2BwV+xSabLMxgphT24focg85n8/w
	DyRRo3xwD74fZVqBtuIEC0PVDFR5wyJpz3RIoufpQ
X-Gm-Gg: AZFdTZdEr7mrUVq2aia+D9ztyOvh/dM7PSaV8QDVkH22pqUdlz83bFbJKhlvXGjihX0
	+VcWkZyLXggvreAaQllobt9sFcMGWT68epHwzpLiBU3/tARdj1PbsLgoOBFzh5B0zImD2enp2+s
	+2ftYRUO04R7X4iL+zUNBgOOAWuCbvMgalaqXqWzgC3UmWXiBrrrgfUdoHlOq+pB6fblrgUPECv
	bUo6HXFi63VQmSxW2b5IPz1hQ20yej0XFNCvUMsQmZMFnKtYPUiGIa+k/X83d9a0LwGaPf8Elwk
	L5GtjiiWi+1H3s2RlXBTl8z9JdXlC6VNPY7tgd39CZXr0nrzUQtLmxDLEcKto23D5bd9pkEJ4tF
	t7UC4/IkGiN0WAp6BGNj22lsvHs6B9OlNNo7sih6iZcdM8RmDRGGhTFJ6/mswYAyv3CSXSSE29T
	TekSdo66/oDznY
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id
 5b1f17b1804b1-4bb887c2cb0mr926554915e9.2.1796294481033; Thu, 03 Dec 2026
 02:41:21 -0800 (PST)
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
In-Reply-To: <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:06 +0100
X-Gm-Features: Aa3M54pj3syk9rt4KVw4urPlL9sVDLovY2QfvTpLAqc_dAhfiJKYwI68X9JjUZ8
Message-ID: <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Wed, 2026-12-02 at 17:06 +0000, Gary Guo wrote:
> > On Wed Dec 2, 2026 at 11:39 AM GMT, Philipp Stanner wrote:
> > > Currently, Rust's RCU abstractions only provide a full
> > > synchronize_rcu(). Many users, however, only want to wait for one gra=
ce
> > > period if a specific grace period has not already passed.
> > >
> > > Add RcuState, an object identifying a grace period, and implement a
> > > method to conditionally synchronize for that grace period.
> > >
> > > Signed-off-by: Philipp Stanner <phasta@kernel.org>
> > > Suggested-by: Gary Guo <gary@garyguo.net>
> >
> > Please ensure `#[inline]` is added as Sashiko points out.
> >
> > Acked-by: Gary Guo <gary@garyguo.net>
>
> Thx for the Ack
>
> in this case inline is kind of non-controversial, but I still don't get
> what the inline-rules are for Rust.
>
> Sashiko-bro for example also wants this to be inline, which does not
> seem reasonable to me for status():
>
>
>     unsafe fn __status(&self) -> Result {
>         // SAFETY: Safe by the function's safety requirements.
>         let res =3D unsafe { (*self.as_raw()).error };
>
>         to_result(res)
>     }
>
>     /// Query a fence's status at the moment of the function call.
>     ///
>     /// If it is signaled, return the fence's result, i.e., determine if =
it was
>     /// signaled with an error.
>     pub fn status(&self) -> Poll<Result> {
>         // SAFETY: `self` is valid.
>         if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
>             // SAFETY: The fence is signaled. The C backend ensures order=
ing.
>             let status =3D unsafe { self.__status() };
>
>             return Poll::Ready(status);
>         }
>
>         Poll::Pending
>     }
>
> In C we spent years explaining to people that the compiler should
> decide what to inline, with only some exceptions. Yet for Rust we shall
> decide ourselves. Why?

We make exactly the same decisions in C when we decide whether to
declare a function as 'static inline' in a header file, or as a normal
function.

Alice
