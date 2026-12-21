Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837386;
	b=2o7AsZbVFPiq9NXdAVrLD36VvFAG03LWLTtM2NBgxqfJpErIDjWdZc9MrzMgzoYGABmv
	 PgAVj8VWBq4M58cHfJ4U9MKX7/dCyU+CXohouBib442lpqC5rjBWN6+D5jHTT6cWHzkxL
	 3sl0G86bCqsPj5MmcxFtUoW1BzlM1Zg5E05NiASzZk1xs+GR2F/6v5zMh6vK2uws55+uL
	 KUDO5TeKbErpdCFyneUNAqTmCL2BR20i/W9g7o8oLxauWU0LY0e9+dYuBjqg0xGhgf7Nw
	 YqenEydEN02Nsrqb/el6heGqgJ8ZWSfmn780ygDeCmf3F02iJ9TbNqc9ZQrgXrXcCQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TdvnVwlM68pkq6x9Q1IYG4HpsTf29R2SNsWyKl9212c=;
	b=NG919TQ7pHaN8CZok2maSI9i2Vr7vTidx7Pt8cqSG5NYrL0nTDIuupypn2gldDD0tjY7
	 nHg560NsoyMtuLqFXDcHQsRJTWwoQ9kZs59bhXizM8MUtpgSda3bG+987kAAqmbyP6QjN
	 5z9kqeMOZc81fDohhIqHaDN/Wb9I5crkVfoA7uHPfrebyUPEW7OPYmgZCCVn13duwNHwS
	 7k4+hg25d+plOEOHt0sCHlb3hr3YXUHoqwZMsFNLtdpdPfE1gtK7vb6ROqxaWEc+zacnu
	 RUUM0fS9a7S1tEWz1hbMKckxvsEHKXrLOXuHaHA2m67Py46JCap75s7fd0aUO6vgpEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu+zP1jr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8CE606A33F
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 07:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8CE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu+zP1jr
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86649c36fa0so1720170a34.0
        for <rcu@vger.kernel.org>; Sun, 20 Dec 2026 23:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797837384; cv=none;
        d=google.com; s=arc-20260327;
        b=Y1ZRZ4WCQ0Jj/BCoHfbcSXA71PxZIP90wC+vKuWDxHg850flvpbl3f+BERSoP0CgQa
         6B9kFc1bIeqa8etnedymwWz5uYfs1vD2vNTg+zyQHLHq9KD4X5eQqqSwEqlc2W8f1mXE
         etVX3/ZruDVsjP2cgwAGVJvuSennJ8+qyTOOCkuCH7DC/IIkDcnZ+GpvNo3T10cDyYD3
         ZFDex7yhtz3b677ObIvdLjVnt92Eo9CnwGu2X9yu15ezBu6bmblILFTAqpNJ6FcXL4Op
         EkC8vowxIN1PUQkeE6FbimFb9GXQQ2FMGfJHmrwjw94zV4etTz33UPyHMSHxHgqZhaz2
         cVeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TdvnVwlM68pkq6x9Q1IYG4HpsTf29R2SNsWyKl9212c=;
        fh=IlTN2msjNQqjuACw0REBBNbH+OQrXZQqw00BeNmjv3o=;
        b=VvUXY+6mXfiS3sFY5ZzV7YzhNsvmiyz2R3Y2JHvK/NdZxBcCKDd6TNxhTh/0nRLGnd
         IpEKljGrK3GqPLgtFaYE0U0vnhNmNJPSVau7yobz0cxppWJSJDBVGcnfPDa5xwdPF4nO
         LoVV/o5NquAZK3uMurFwPvvDtfJFxSIrML4XLWNOewa1oIU+z9cynvVo+Lh4mwxobJkp
         sBcp+YtJd85K8SrFoHj9qEcwgQA39CvqfN71HcfExZ57MY2t04ZRIC1lN3nNqOhJEHic
         iRXAjCvSpVY3/23JNR07wGncSbAiCZY9sc/8B1+MiZNonwQm5BVTwYZo9EoJv3TDI/a2
         Iesw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837384; x=1798442184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TdvnVwlM68pkq6x9Q1IYG4HpsTf29R2SNsWyKl9212c=;
        b=Iu+zP1jrpNOt+vqH9daMQOfLJVlhjIcRUAimU72iAZQhYqqD5U+8oSwpSub+dFpGKS
         Bydhllu47YxX9VeLoXmspklJEru+uqmYzvXk5VqYly+o8dqYiyvmp3ehclLL7s42ac8L
         /9AXTSRuHaAU17jxqqBA3CEdS+ngGL/RETM4b/PrOPEat1FuEg7ChWCKvzfAPbZAAi+s
         0bJ/uTRaxX7vFfp8MNZzWtQ0d1mxO8GAOt+KvssaaKyunD16NHsHtZ3gQyKB27Nd3WYn
         80Yoidim3lMpIlgItevC9vbyyn9BR8Im9IE1JVKcbVFI6uqPjxdFC+s7fViCEaFzpkY3
         ZBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837384; x=1798442184;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TdvnVwlM68pkq6x9Q1IYG4HpsTf29R2SNsWyKl9212c=;
        b=i8s0PB26a1pjjHk1/O9ajB571MDdozzYrk4Hv/FPlIyXilw0hZ1CZgvYYS//xVUNVV
         zGtWytjkBFRHUa1bYfqGPedx11hsWElvchVS9fxvro8Qy8lds6S+d5E7r+h4BiXHPy7e
         JjiHXFmS/uJZjKI7och8aSBTW/4x7lhWYXt0m3jYzt1cBMIztXz3CuvtOWzQVef72b+2
         PXvAvUMlAUCi37qkI/Ppa1xacTRtjqLW3cWQnzDVIgy4AIiKQUvU1SEJcJbHXBub7lsO
         vjSYuyNZiEIyhFjazWfawlms3PnsqeIEgthk+TnxDQX47rohYjptDghGTPOB3ndFrQgd
         Nk6A==
X-Gm-Message-State: AB4q+uFH3Pu+1X33rq5H6t2NBMxXPOd6mmds+mEPzXZ0aJ3AczNBUKKW
	rEViklejRHX+IgoaAySYN/CTXUf97gIUmSMLH+JogvbVgphvZ+CWUWpMdaHFh0/2/VJslhw9YsA
	UDugBsg7zUjs8d2BMGKSZZs+Herbds1w=
X-Gm-Gg: AZFdTZfggHeRJSQCwJ4TAg6H8NhT33VhBWsibiymG9UQ8pPgAuk73vDMdqeX6ywerwG
	ZyAleF+7YurHRgZ4D0TZ7egQE/mGGzzr+00a1wUnIEWem2Lm8ZzavYb5mXhFxRxjzow2rd/HfVf
	4de9mw0X1yeyq5ymNp+gDZA/xJo+90F2Nl2h7xbzaupuMHJuMsfJ7V2sHGDJuIcYtEls6U7o8mp
	NZltSHXC9lhW9QzEQ4fwbklEpwwBYFyeCqnsWr87gqkz2OaYCJ47Z8QKB58x86aNISkDNdPSuib
	OYHgj7bjwdze9m6uTClII1/fQ6aJt9tUQRwKigfJEPvConoNs1/OetrE+BUwJdywK70jwG0HHfI
	vdl0VznxcdcWNRgy8LOmeBg4dH2URuoqjOFxYKi3Ytb8iWMGzYnHsRZiJjftXi6IkEEplNNrKNA
	OK1iyZUe8kiP2KTnxyLlgxhwWWoruteqxFPfEHIBHckB6ryg==
X-Received: by 2002:a05:6830:680d:b0:864:3f42:72a1 with SMTP id
 46e09a7af769-86647576793mr5372627a34.5.1797837384566; Sun, 20 Dec 2026
 23:16:24 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
 <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com>
In-Reply-To: <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Mon, 21 Dec 2026 12:16:12 +0500
X-Gm-Features: Aa3M54pCvfhEjCet9kOXU6vGZpsS-RcSrA3QHXcre02c-tLdsSxSGjRyF3SoQdA
Message-ID: <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
To: qiang.zhang@linux.dev
Cc: rcu@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:58=E2=80=AFAM <qiang.zhang@linux.dev> wrote:
>
> Thank you for testing it, are you enable CONFIG_RCU_DOUBLE_CHECK_CB_TIME =
?
>

It was disabled in the original QEMU tests.

I have now repeated the experiment with
CONFIG_RCU_DOUBLE_CHECK_CB_TIME=3Dy and CONFIG_HZ=3D1000.

With the three tunables mentioned above, the FIFO thread
woken by callback 37 observed callback 10000 in five out
of six trials and 8832 in the remaining trial on the
unpatched kernel.

With the default RCU tunables, the results were identical
with CONFIG_RCU_DOUBLE_CHECK_CB_TIME enabled and disabled:
10000 without the patch and 64 with it in all six trials.

My understanding is that this option improves enforcement
of the time budget, but need_resched() is still gated by
count >=3D bl in softirq context.

--=20
Thanks,
Mikhail.
