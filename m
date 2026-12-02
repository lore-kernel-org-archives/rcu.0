Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796247746;
	b=MeMXP4rxHlqpYW7lvvmQpjcblpg1UN/ch9xwjFRmM5R2mTwRGLCcg1f7ZXgjr4NNe/ze
	 VXtBtnlr4qLZHtPHj/i+rFcwwdOY+NwmcHDgy8ZBro3nlWDVAwZ/Aft41ESUKLxQvwRPy
	 FVUPRJQULTDN//d/CgHgaezYPfUm/BhFqqRqSSiA9REvjsRlLPjKx4YVNe61CpMfzza51
	 Qt1RX+/7LE853/Nvun0DGdLmsfKf0QKa31ytWZxtrTFPfMWx14OGANupCpqJ8bstcWWK1
	 u3SLjI4rWfFhC0lxEGE7mHq4U9UvTmFnTNfss5havtXNz0ycPfo3XtaZPfmzPJszifQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
	b=3IlnmERrbSLxsNlI0QegzVKq8kd1WFurOyGj8/ZifLJEeTIwSkRlS7DU1tGu5vDjT5g9
	 AzhciPgHMeXr3z8otvtpjlwp9gpbLlbFHkn5o72dL540Of243gCfIdbFiRIJ+TrXTB/EA
	 dYWww/V5KotqssynFhmgu9zAb/j/Rezh19YPqoT82nCjIlp4PYSuNdPttFB3EF/Y5a+0G
	 0xk7/Z6vd6WBAVjzum6KhTa/iusH/vRGACrKYlaG9ew1th25yW4LfpjLqJrkBH9MPxnyB
	 X5yhRqMzG3OQ/9s2Xl3L+tUgbaKklJjtX9lKW5XpBHcSusZ98vD6K/AI5k1nPP7LDJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=joelfernandes.org;
	spf=pass smtp.mailfrom=joelfernandes.org;
	dkim=pass header.d=joelfernandes.org header.i=@joelfernandes.org header.a=rsa-sha256 header.s=google header.b=Q4XcUwQX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6612D606A322
	for <rcu@vger.kernel.org>; Wed,  2 Dec 2026 21:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6612D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joelfernandes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joelfernandes.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=joelfernandes.org header.i=@joelfernandes.org header.a=rsa-sha256 header.s=google header.b=Q4XcUwQX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so112341285e9.1
        for <rcu@vger.kernel.org>; Wed, 02 Dec 2026 13:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796247744; cv=none;
        d=google.com; s=arc-20260327;
        b=R5staO7Sk+ReZSsSSevVTZSruuSzBH98Mf3PAk5uk6ZDkRfs/GqBQ8oFAFrI+D/nvf
         fvA+e4OXf7Y7L+v43cI3vr5KtWzB5xYQmjwOJw4CRggzrPVKS0VeNTcHNxKxagux1Fe2
         JyXXY0atxezo1QhR8ZYumXhcm1VDLZhXtCTwgD4u5aAu1lJ0izmkE+OiT2h7xbYqUihh
         tEKV/4aq4OlH9/evdzn4JgweNXbVlrn+2NmdFRM4K6sKqyWwASCvHUo9+ztelyGglg4g
         F1DngLOi0fXGV8C8STwER2NVTwTo/9Lms49sPCopzYupGfbmitul39MwvoF+kdA4faZV
         1o1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        fh=8jTLTfQm5lVo+55UBgftsQ/cJlNovzDQzzVNGStKZyg=;
        b=KDGTNYTeyfpSWJeHqUIlc7agQUqLPmVlUFFY62dB5AjkX0g+fcZ1nvEa9s5dYOm9O0
         MW1DAhGTouhmYkYt0bWQ5v7I0Rnp9AVXkpWHpMiEFSp1y1ARe8PHOXQpyJVrV3aOQVG2
         8yIsTST2JuEiTGsUyOQqbcCLPRpaAGro7goduUxFFzuKp/23oO9Ywrzmp/1X0tro+pl3
         qnUhdnFpfOllm1oiMx2HQqrT0VWwCnaOqEgiuIemBr+dfewxWGKIeyh8GnIUTEVcabBw
         zEqaC0GfGXJXHEyKim/z1dg5ZBKDFKjUeHBOIrlr2/dms53RBLF+SJKz29BdvxQugvXz
         ikQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=joelfernandes.org; s=google; t=1796247744; x=1796852544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        b=Q4XcUwQXIJc8q+g9v6RiJBS+WaptVIgpaz4pOblxKj0owsCN8EffIxKl/cOgNcbq71
         KzIDYWCLr3NLyv371nYQhfAvy8GUV7eHcdMof83TzfCv9d++4KQ9stDVpKz3B+XU8J5Y
         YHArunELwept+a9PIpJJ+k0C/ooIi8ZKsYkMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247744; x=1796852544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        b=Ae8HNJo2skflW8vIXUqWUNTP9/uIcrltBYwrP+3KWqjReEHKn/P7EJlc1dg1wo5qAX
         eHgrHbJ018LLuKIdQphRdUTzHHGVJdokO2NKe2MQjmmesM+KmRxPGtGqv0YJrKZwPCp/
         GjvaF9LTQkBqTvlGkEeqO5KpZ/Fv8q5s6g2iQG5k/ZMuHwklN+JXVK+E8fJnL6yurpGw
         bIn01de/iWykvuH8ScuTPx49N+T01n2KuR+1VmbRRBLcxvNfIVMnIcGgfGwtzstRRcOm
         KVxh5yh/MD/nsiLo0CARothtWVaotZYhx+e3SV5whG05VpzBM9ZE/rFjpPnr0urcSTUr
         8BBA==
X-Forwarded-Encrypted: i=1; AL+hErGZ6jGuQCkGsQOH3LPy99VKzILnMUJDEQguKbI9jE2nbf7t/L0xxsDwi2K6dj/e8Yz6HhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/goNWvjqkvZqxcdHcoNQlOo1J1gDxSyHDVFB1UL0stOfRyI5wA
	otfBcyTP6NyLxmDtlvJVW2U70QPYe9CozYZVLRSzpCEyeGLFfDL8Qw7K+I3ddWwoOfEPExSn6uh
	ab9zBPf2fd3UkItCWeF64WcBh/A6nSAEOgh59O85C+A==
X-Gm-Gg: AZFdTZdz3D+KajvrHtndyvCUJmU1nUrRjakJzcuXu2EN6Mzt+TVfgEuPkQaj7WBJIcX
	8yPHCfSbQdDAHZmQOdNk/p/9TClFRmlyX8RwCgc8SjBVixvDZZguKUOwYZH6Ees35Cw2QdtSeip
	HFPrBPevkasBuLyRDoyiksjA3AHFSKfjXLwGwHEve/f4h+BcyLdMih6amidJ3/ndQ6Wam/dlPl3
	iEcfkjHZan4l6UHvd7zbgAlncoEoGWcG7qd4ZSpPjWVAbSque1JXVoF2uN3QH8UdSfq18dcCVB+
	m3uuS8lo4up/KnvYmVJG7a9ID4J0D5jliA6MeU10IANIxdZhuK4wurTD6ualC927Gajyy5Dw96b
	alKMrAq0oyb3lIcvFSs5lF+e4MoVcL7dDcOYPz6+UsWFqTOwLBtWQQtPha9mTHw==
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id
 5b1f17b1804b1-4bb8880ef40mr1044379185e9.15.1796247743777; Wed, 02 Dec 2026
 13:42:23 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202170448.2675647-1-jfern@kernel.org> <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
In-Reply-To: <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
From: Joel Fernandes <joel@joelfernandes.org>
Date: Wed, 2 Dec 2026 16:42:12 -0500
X-Gm-Features: Aa3M54r2RZ-T3p1T2_el74Xg8s97p0-kZikPhPGVvO9d69ZkCZsNQT7DYLZi1uU
Message-ID: <CAEXW_YT8HcDvxnWDh3z=8bWRPwmJU5NsjgWCkgeaQnXv_KeqaA@mail.gmail.com>
Subject: Re: [PATCH] rcutorture: Run TREE03 priority-boost and
 forward-progress tests separately
To: paulmck@kernel.org
Cc: Joel Fernandes <jfern@kernel.org>, linux-kernel@vger.kernel.org, 
	Josh Triplett <josh@joshtriplett.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Shuah Khan <shuah@kernel.org>, rcu@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:10=E2=80=AFPM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:04:45PM -0500, Joel Fernandes wrote:
> > The priority-boost test holds a reader in an RCU read-side critical sec=
tion for
> > up to test_boost_reader_ms of CPU time, which can hold a grace period o=
pen for
> > seconds. This interferes with RCU's forward progress testing causing OO=
M
> > errors.
> >
> > This commit therefore runs TREE03 with only priority-boost testing by s=
etting
> > rcutorture.fwd_progress=3D0, and add TREE11, a copy of TREE03 with only
> > forward-progress testing, by setting rcutorture.test_boost=3D0.  Add TR=
EE11 to
> > CFLIST so that both are run by default.  This costs one additional scen=
ario
> > however it prevents modifying new and existing tests which lowers risk =
of test
> > regression.
> >
> > Signed-off-by: Joel Fernandes <jfern@kernel.org>
>
> Good as a workaround, and has the benefit of being simple enough for
> the upcoming merge window.
>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
>

Thanks! Will carry for 7.5.
