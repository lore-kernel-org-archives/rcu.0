Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912504;
	b=unbaqjqroPGT5aFRW+1ET9EBXtSXVd7JULs52TlCjUfoTK3U3c6X7A5J5NB1fOAEyUK+
	 L6JJaHS8GrOVLFzSFN0d4huNYcl0sEloWtWyS4XXcEtRTD0LWm36uS6C7CmSYEI7gjIyf
	 xTANSCl0SC2Strb05+kZVkjR9MP5eSyMnIyF2dTX8aqj+GUNXze9JHXzKFnPJ02j5i3/p
	 E60BSP5KiDuwW7mZ3Hn7UpV/Ey4g6T/BulHzJSnvzpVkxGdUX4Uqa6ojkpaoROJ7yGc4W
	 CUIGAmjDnVZTf4cpQjIlKzrvNqRW42ehx3PPefVWhuzzV8kharP6bNcfqv/rwSWfiuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
	b=kX2TDeOm4MIbC/E9J1fzGY9HAy6uvOULywDHyAVnU1oU1tktsTgw2PmZwccaR9BPA/uv
	 GflUKB3ROAumtu5EfyNbLPhmQcL3dO0sFgR+wtBa5tqs0TD+AZPF7517dHchsAyVSI2i9
	 GGMkinSE1804J92KXJXDtj3ca+1HlwzBX9yhfyFq8ijHwuQwkuA7ScHXs57UVNBzznCfK
	 ccxRQAO70oYyr65PnRNSyc+bKxqAHnzdwrkdlNPDoS2skworawqJ1pksh77SpsvFhQTRI
	 q52Q0xrKEOrCSKi7sD0f7+Ds6zBPC47Hz6o0rXePGILX90/MChoBfPTdsjXZfZuSd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SDLyQB0A;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708E9606A698
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 14:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708E9606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SDLyQB0A
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so312514c88.0
        for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 06:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796912503; x=1797517303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
        b=SDLyQB0AZl8NhqEVydNWjgwhQ/74Grn52PLjwrw9F1Au+i+bIK0KEKSJ6Xf1aRMiFA
         dJc6hah+7XWWZ+S6OQZSUVlIHbx1tTqgZJPfoTG/QJtGZHbEO5Z8rz+t6o2ZJ7PKnkR7
         TFmb5u7DbSxztT1fGC/j28qj9qJ9BB9OnwjrUM/A7VdCbtzTxmo4fl1wQRm7p3q1ehXs
         MoGGcmCX4QDfCYHzJkS6cqiVLVrRx1tswKvq1d+KG6AOgu7nycdtdVHNeHBaR28IrN2R
         KIdANYr2bE55fRPJVFH6dONC5sMF33+3HcFprqt0froPCO0eTxLPAGcmuihCovzy5izP
         y27Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912503; x=1797517303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
        b=XGeRl2KPFDjKDIduO/ZbmabKm69/EOldO3vjd1ztOL6xFpaet7siKiLc/SePXPAXvD
         KLXcZFkew11iCXgn+ZyT3+uDNh3QDtrmXE17SlMPx3izn37ZnHpxLhJe1ew/IjTG/j1Y
         PBKcSlV/9LLUxlv3wgx0b5QfUk1A8nXDcZXvDH4Bp/RSP5X3mAMRO/YLBHbaeGbt6spw
         Da2qbTeC/YihkZcIU5nsgPqkBu57AS1kwSGcCW2r8mC4Evv2n4uklgEQer74cmY/pO0W
         fcEM0GOFNAqVCwKxL6QbUaSIAZjK0fiCizbc1YZDzQeKgJuDNYpDzgDqmwNIdrZKfv2F
         G/VA==
X-Forwarded-Encrypted: i=1; AL+hErGtrAjMx7f9oNIbPqMdA6yZyxgTDqWEO+69tIBXcVI3xLQLDzPPh2O5f8s11DZP5ytcbII=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvGeV3MHC3Vo17Y4Rc4qGmkM+7a4mBJlKaFUpUi8b+hKiwBEr2
	C2MVv1TuFOd+TWKr8iOZA7XwY+4pfyq/vV9FGhCA/CQvECn2FZuZL/chJuMxcf1252E=
X-Gm-Gg: AZFdTZcJPGJwp2mG85ARw9JHfUA67ptlp+dJbsJTuCg6fQiwNtcjRFLk34mgM6l/UKm
	CS9JUrv47GzUatuFyxNEULthvwzuc4OrYMPZc4tOCkdQF9ARmuISyZkvAD54RRPSe8kKZGHfRaV
	iunkkwQmTg6TCKu8hJN9H4eYKoYtqTxoQBtsyBaEqTsJ3swQP2Ge7PnDGHeonTrhG9fx3IhGXGI
	gHeBKZS7ovdDTrhHGpQmWn3HyYEWwt6C47jKIlHGfPjnB1Onx0HdFbBbkvjYuMtFejFqc6DaHq/
	421GD0MEGWcOHG5ZgbiTX92eJL5kua1S6v0iXbp6TV+FVPW7gwFcy2vr82HKK3/Q+ld7sRWOPNS
	4dhFl8+Aq3hBv3MzeFYUp0tu5B8yKNPkAFIy9zxoNOE2oDU0Y4Uv0BT0yZYvCd30haA7QrgB0EB
	6jXxBIE5w9kN5s27QA60VK1m3uuANIWGwhZwOoR1wr7MaJLY+GtOF74Yx9g2Goi2bonyzK+Ya1m
	SLuJiZ/f0GbHw8tZobCG2IEBYQVz5k/mow7Vgb+4ELX+EZpcf5v3zFVfbRuDMuOMI8BFFteRuNX
	UIs/fWXzYJW397Cn+H8Ud+LuwUz8THiJVHtkxfP7E5OO3iAyclaSdASvPnYw5sgJbewCGfiEH/n
	0h/pa85bj53rBmxGx7T7dKGdUUBuVXkNE+n04cm23X83+DhCX
X-Received: by 2002:a05:693c:87d1:10b0:387:5117:e0 with SMTP id 5a478bee46e88-389bc549de6mr6013005eec.7.1796912503358;
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20297806eec.21.2026.12.10.06.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:21:42 -0800 (PST)
Message-ID: <22252011-59a1-4270-a06c-05a3cc3dcdd5@kernel.dk>
Date: Thu, 10 Dec 2026 07:21:42 -0700
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Silviu Daniel <silwhat96@gmail.com>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com,
 rostedt@goodmis.org, linux-kernel@vger.kernel.org
References: <20261208141559.4153-1-silwhat96@gmail.com>
 <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
 <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 6:20 AM, Silviu Daniel wrote:
> Applied on top of v7.4-rc6, same box and reproducer as before.
> 
> Without the patch: rcu_tasks stall with iou-sqp as the only holdout, nvcsw 0/0.
> 
> With the patch: no rcu_tasks stall over 300 s, bpftrace attaches and
> exits in ~4 s. The SQPOLL thread still runs at 100% on CPU 31 with 0
> voluntary context switches, as expected. No throughput regression seen
> in this (rough) fio test.
> 
> This seems to be the correct solution, as expected.

Thanks for testing, sent out and queued for 7.4

-- 
Jens Axboe

