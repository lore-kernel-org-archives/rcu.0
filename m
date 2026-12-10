Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908824;
	b=nRdePfZx3ZfSlWBh8f7+kY63J/KGtvrJn6Lj1CsKdB9Kbz4Yy6j3pMD/2SQmvYDL2UzD
	 9vMIM8JgO0XTEmJBiRzI5l0xjkboKoblBj+NIxNDzund87v9NLHZMsQ1mGjuPlqiFNWv4
	 tQNWvkAdmGtmPywS4qCmQe/nK2bEcipSEy+a1639oHwfMuNBsUDpop7lF9e7Psw7SAhwQ
	 cdsWUHxpBVkZdxBUYD4r6P0wnW8Z5MyObuBUj/LGWGVArbI57mSSL9w+MVRxmbhyUertJ
	 J9amkCqvq5nEjQ8vUMQkw+sJcQhNhdBIRl9zZ8DkkUss3EldfYS9NVLvTzlrNKJRAVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
	b=uyaDT43RNUaKcQK6dI/GlpdKAkgrMfZaHDKqg14a1mCSHhrB/f5qe0vOKbWw+xAspjln
	 jcD7FSTU/X9Un39cVA1xSO8THGPWuzK8BZQqqAKleMUakejxw2Z80k2yOwlfiNKRbTyUV
	 IE/8vmrBj6Zm6nSyc4jHQROAGoikQyW7QORxWjOYR3iDQEHJagEqxpJF+GqSU/1dkRkcz
	 gwpZlH4t+1H54OANNXshX7bwzP1P21agDZJHRHgHZ91szrUFHvxyH87aWk8rGb39WHrhR
	 7279IwWxsSgJvWFuTrGiyQQUSlTGoIvI9ClhQhonAZKkxZ40Sv6PZMrIT9n9N/gjIBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrV9doJ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC55606A32D
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 13:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC55606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrV9doJ3
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so104169866b.2
        for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 05:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908822; cv=none;
        d=google.com; s=arc-20260327;
        b=R91W0rUWzVP6xw7Jdhw7eKLUwalt1VISLHDEVWfiE1l1klPit9a4Mvl07GdKjVMtJm
         RecnjddpFrsNZ8xNcOAx2rqkYT6XD2ayI7I0hUMIWfoBvZw2lJgAEz0zGzP3tlgR0StZ
         HKrS69t0OCDfWKBVzjOj8563jrhDlED01ZnOyjZLAxcCtUlrYKbgqhK9z6r04zrEwJCv
         0iO4QTG4DsWp2eQSel/LU+d8YV5lVuESNQII2AXOIMFTb7u/dJAeXgrn7alVwlfYUBrl
         j2/SR/vz9NBzRGQRWyI4jwJTIfsKl5GtSK8+2CTYCABptlikm8231Yc+zmCiy134Rj0U
         WQ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        fh=cNS9t1z5vflhg+g2iRefMdintmU9bufX5QIos/DL32o=;
        b=ndtAkrJ5xKOOKaSU/Xue5WtvOo6QTxP0/IXLlSOhp9zibZMya/2K2V73d+1rAUZBVJ
         Fw6msWvFWKRbhWbYA0uCnHnSFHZ5Yznc58ZSge8AWPRIuNrklAMsuXhK3A2kYvYKeqEl
         AUa2kDUnm282j//jBpMuesMZ/n0bE6UHnfpxJZw7jk9Tta3nguLP4PDPgkKUYTK7sxg8
         QEsL0SglAqXfVvGYGnc62HQSJWzKRsvcYxPtu+OLod9q0kxzACcWo7rMpOYtXqjUDD54
         M1xfiNMD4WGWU6tc3RPK8V2NFTEG8AyvwltRaEmex1B0nxwsKAo+NWllohdgx8LPwoR5
         KqRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908822; x=1797513622; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        b=qrV9doJ3G+5QT4oBreo4BTA5LhxhJt1SMj2aCxWOByqskKaAcBUQ5UUsQeUeKIvi41
         Gtwca4udXNu8X75jSxnmcv78D3mUSu6y+5IHFLv7dzf+1qd3E3kns0juTIcHzKv4VVQZ
         NB1b9EIr6A4nXObddgFLjdynBTDfu6hRIa+MjirTJBOeZhPMnQKibB64sQzo5uvVny52
         VVhvIFSYgB1/f5dW/RtPjKAMqhW7lLU8JqtA67JtuAhG1U8flt+9nBSKdSw4wRdPXFGt
         lbiRRXW+qoc2c2oOIBNDhqlVIaVihgGrSR2xCbWomd0sGgkHAb9pRwEcbiCcUKDJd7UE
         Bxjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908822; x=1797513622;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        b=yrcW9KVmQvOm1fr49wGrFeOCoxsc1ibvQwAFO4YYAR0nEW6+f1Eh5aBmLYxsrrnp2s
         4PSUGcKAkuxW0Zdu5bvMPEj+HGIJ2hHmMcRU5O8TRYvYYp1esKrwRWFUIuygigHkh6CJ
         1fYtuGodOdGi8nxZuAIhveSMTKdjeufC0JkSIIlYBKo7FI/x/xbhaPpNn9/m/13NwrFf
         eEHQzj7MUOxXVNelFk8SnrvFxxlnB8B9RBhSnhPe0XyfE22VvaAa7S/tVa5AgirqChFC
         A2aBSRc/kV9GR+UZ8PabF5vX3ABnTy6/FciRiEh9LLGW6YIT3+Yxt/FUlC6SLHRC+i0o
         7MBA==
X-Forwarded-Encrypted: i=1; AL+hErGJDcQJ4IvD7OJypqdn3WFoZGQEdNoPLeukBF5R0LzVcJrkK91xYuUiaWhKrpIp2TOUqUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KGfG8n8aucYxvUieKAVFv9BDLVfgdu5KrIe6Q/lXcBT9h1VWq
	g/NNszXGqRoqYDVdIQfQBBfGnfTVTZdAM4s7raHKFz0o4a5z7QncuHmb0l4mHeglG20ZZe/5nNR
	7L7btU2JPky/aBD61BRe9Px1jx9aCMdg=
X-Gm-Gg: AZFdTZeA/lw8uilWaCP/hlKnmQJvAJqW5oUWcZeTzQzdrjOw8AIRwgLJNDmLgyUrtOr
	oYAVuHvE7WX+UWxpsI4Ck/5NsDO8mwx0egMuZqAkTeKa2FZFVSXwdd6/pWXWHNAXfYFM6W2Sh2B
	4S+8bSI0f9+IiQAVsk3C3jOt3MOe9X0Vn2DCjqSHMEhwYieP9w6G3wW7wqFoGdHaO89p9hiRss2
	caLEupBsicqCn8YffnDY2331b7hXSXmqk30SWPmJ9jJ9jbGvLo0Tpt9Ts9PwKzH5J4ZpT3rFcNN
	0VOdv9kMlNoypnJMf+/z7zktfgdek+R+iKIYW2BPvUpYzG2FP+pgZwqO2J9zWunIfwwdLR9RtvI
	lKUnUr7W90HVC+NBtUm5vo15aTjD74dopgOiT2HfuiQGS0WR78BQyz9tz6y8=
X-Received: by 2002:a17:906:b355:b0:c4d:18e2:e66c with SMTP id
 a640c23a62f3a-c5596459883mr320643166b.18.1796908821987; Thu, 10 Dec 2026
 05:20:21 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208141559.4153-1-silwhat96@gmail.com> <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
In-Reply-To: <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
From: Silviu Daniel <silwhat96@gmail.com>
Date: Thu, 10 Dec 2026 15:20:10 +0200
X-Gm-Features: Aa3M54pytKvn7Z9S0GJqGBpg9QZCH9aKZPezdRkciQeVxA5histU9HK5Ctzc7YI
Message-ID: <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, 
	josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com, 
	rostedt@goodmis.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Applied on top of v7.4-rc6, same box and reproducer as before.

Without the patch: rcu_tasks stall with iou-sqp as the only holdout, nvcsw 0/0.

With the patch: no rcu_tasks stall over 300 s, bpftrace attaches and
exits in ~4 s. The SQPOLL thread still runs at 100% on CPU 31 with 0
voluntary context switches, as expected. No throughput regression seen
in this (rough) fio test.

This seems to be the correct solution, as expected.
