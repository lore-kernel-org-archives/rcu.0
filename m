Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346425;
	b=G6TB8fixBEui/QFbmFF7+eXFWIAJnMT3yiZ34XS/wxXfYf02Lh1pUTqHhL1xeHHdC/ba
	 w6oKD1rpr2VQkzwP/mKdsoSrxhEm/LttaFgHp8cvsBOWatjXGbySI7RfW6ILKAjoeRxA9
	 BAlIogv9JAHhgm3m/XScxzxgagiFRTnSl08hEseczcgpcgC47NiTwCYBYwr3HFW8pOSzb
	 reQMRFKIdhzRQPHc2bLnAC6egbsB0a0P8rcGqZIjWaP5L1uFpgKenGT5if7BsQincVgCY
	 xMRZXKX9ECMKKZRnEXICJTdzEKjH4L2rN6ofa2A4NjzTwwMCAG8Nqvr7V29FE9Ffpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ntw3vzg1vy6IQfKh0KmaL3u5OuojDOS6r/oCUk2Nf6w=;
	b=Z1VZPta2XZ5b8sDy7Ro5rDjV0LBl3yWjTD2av5VR7jmuDStZ4Z150VfxMr2J3HHVhJEc
	 uOzs8psPjcbKr1gHAUw+21E7sbwIFJA5TeMsIldwZwBV7exifYjxe8KgsNN/MCEs6MpWG
	 HAIYC4Mh9QCJBFmxbMutllba8tdcO4JVfsWO/ylvgct6bL3fcD1ZdWbyWlhLFG2cfkdHx
	 EbWDCb+jstUyNatcCRz5pSriyXEppDSecWRVKv0yeZ+u0gjrObw1k3Lgbw0KlDD7UMuyQ
	 8nxOkYbT+4M0zkopwLs1ZL7znkePAJJwceu+IP41pP7ICR5WzVBJLd14FQlqatXNh3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djx9GZJ3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE83606A31A
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 04:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djx9GZJ3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7359485eec.1
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 20:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346423; x=1798951223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntw3vzg1vy6IQfKh0KmaL3u5OuojDOS6r/oCUk2Nf6w=;
        b=Djx9GZJ3BnHoELWYw3wvG1+ool7LB8sIN8V8+x1NJCXiko/TWg/qo9IpBW/UowjtPS
         mxR4lQ3JNn7VHxNujqPpe2S8ctvrzdk0vR5zipq6/1A+ZMT4AsKtjXHpEext3yoQBT9E
         qFzNiemcKnte/Vv9GBm2t4FdWOCCyAZJ/AokoR86GPeNe+tDxCza5i9cljdrrtlSXdbK
         +6KQFswMkCAXVsKApZSdNcTjCpT+Va8Y9TmzVmGCGQ3tQoPY9zWedyCuf+suyMC6kbXx
         uy5pYEpXmpfYbNJD4r2EaXvGu47ejGTJlVxmX7DM0phLR4zD7g8Y2RiObsZB96J3r0D+
         DEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346423; x=1798951223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntw3vzg1vy6IQfKh0KmaL3u5OuojDOS6r/oCUk2Nf6w=;
        b=YHlDsOzoXb1GaeUf07tgVn5NTPEaaOIPggehnf7regJtYkmkgR3OpDWDatzafr/swS
         l13Iu8prMs2RAWmmzgxFRU6P6Cq+6dxsjmaiuPFFuBZDxnHK6Q0zKe7tpqc7U4xs6Dl5
         Z3mzlM7wO/nMG5KSwUZNLwtRWJuENGpQUjHb/u05oUgb3jguXrovWtWjGMp/wzGIiB4q
         81qwETaTpdOL2sd9lfeme0YiCR7C5WiPZRr5KyL6JEZeYPE009kFvEnSiAuyJRwkIztA
         tBaSYlU93d3S6MYGcgv/AhThnxWXN4vYwMnA6PDnYFvpf0cO3fRsTbxg0sfiSYVXj3d9
         D4fg==
X-Forwarded-Encrypted: i=1; AL+hErEQy6kBruDB68UVPf+2OaibBfxmJs4HJoux3zklJhmQSodh8cr7JLHu5lA8ifTxFBbMv2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaT+OTWwtDKw0KQgr59FKbOFDczVzu6MhE7ufZuqd6C3CU3F8Y
	C6OzML8eoJInT2jlm59jDYwyjRYOQtFK4cY8w2PNDuCXH0mKw4tAPh5Z
X-Gm-Gg: AZFdTZebo1fG3CbSdKFY0pGwHzjWWWEg/JVr4A4TYlX1MPJpJl0jW1r7HwqbfqC8GYa
	KAXoyAEp5qZCVslZguWQd8JuSKiKBaPHa2VV10ClVf7eqC0N9wFxuUX8+3A2AwWcZ0FEMIba/gF
	CFLwrBdB2y6LMfQr8S3VmgVP/o3dUwxQ9sPHowa6A2+YslsCTRf4RbueAbt09VALfL6b4VnFuj7
	0AfnzDuYVGQ8GXComdS3UzJ8DXwlCxREB2GkTTibxgY8xRwROiyO9prLJXmpkLqPCR2AAU3kedY
	6hueT3pyW1saqP/mYpYUeus5orW0VnOAMsZNpmHABh8zFXKmfwOCyV1cvJBiKntqxZyUuPp8v1H
	xjZfEUo2VzYdwMDa8UzOiBqUJYjY4qWm6uFxCzTWwLoKsTrSmFZOu1iz+cApNNr7UkwnzbB1fWF
	GXNZDPD2UphiDxh4z6iTsSaD0QdUpIvpx++QcfD4GMWaHGJ1kwXE00KThIvOmeEKghzkynjeDoS
	Rd4f1dMP5XtpFqEt5K1HljvcIg+/EyrVjopvM2HxTPYdXsWCX1OhzkZUO64Y22n0cmr3y3313sn
	DCG5wQpaj5jhDyTVzsX16UWMK6hjQ/OMXFD82iqQf2zSfXaRLWQ7TkLbAXX2+2vpYpKSMCb/I0F
	94DJ4ak8PfL+0EOcZvSTjApz+jS9m2jVrmBTlPLyvK19TisLRBbOnvPUN1isfnr3F
X-Received: by 2002:a05:7300:6ca8:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38b278840cemr22228333eec.15.1798346423152;
        Sat, 26 Dec 2026 20:40:23 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm52819223eec.3.2026.12.26.20.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:40:22 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Zqiang <qiang.zhang@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	jfern@kernel.org,
	urezki@gmail.com,
	boqun@kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Avoid creating the updown kthread for zero readers
Date: Sun, 27 Dec 2026 12:40:14 +0800
Message-ID: <20261227044016.2379268-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225093608.3904-1-qiang.zhang@linux.dev>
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

On Fri, 25 Dec 2026 17:36:08 +0800 Zqiang <qiang.zhang@linux.dev> wrote:

> The n_up_down module parameter specifies the number of concurrent
> SRCU updown readers to exercise.  However, rcu_torture_updown_init()
> only checks for negative values of n_up_down, allowing initialization
> to proceed even when no readers are requested.
> 
> When n_up_down is zero, kzalloc_objs() returns ZERO_SIZE_PTR rather
> than NULL.  The subsequent NULL check therefore does not prevent the
> creation of the rcu_torture_updown kthread, even though the per-reader
> initialization loop is skipped. with no readers to process, this kthread
> repeatedly scans an empty array and sleeps.
> 
> This commit therefore make rcu_torture_updown_init() early return when
> "n_up_down <= 0", avoiding both the zero-sized allocation request and
> the creation of an unnecessary kthread.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> ---
>  kernel/rcu/rcutorture.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 7f1c42e30065..cb4141c8da00 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -3183,7 +3183,7 @@ static int rcu_torture_updown_init(void)
>  	struct torture_random_state *rand = &rcu_torture_updown_rand;
>  	int ret;
>  
> -	if (n_up_down < 0)
> +	if (n_up_down <= 0)

I also tried torture_type=srcu with stall_only=1. The updown
thread no longer starts with this patch.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Kunwu Chan <kunwu.chan@gmail.com>

>  		return 0;
>  	if (!srcu_torture_have_up_down()) {
>  		VERBOSE_TOROUT_STRING("rcu_torture_updown_init: Disabling up/down reader tests due to lack of primitives");
> -- 
> 2.17.1
> 
> 

