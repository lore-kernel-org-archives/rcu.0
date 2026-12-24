Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117440;
	b=KHaj85YzTeJjPNhZPR98XdUKMEFjztYN7CX+Eoin/4cSTshpEP8ca1s1eZJegPyejaOU
	 6+HGPGkpS4BSj5ToUd5FWXANe52fbnkxW+Cio/xMLebP/ce2RwbUkhi6qFly/6cO8zW4h
	 3GJX4yazSe/xzHbUK19e25QJzzDskeRPqSkYkP7kXnebdQC3oDHjhvjHevyoSQBwzIWiT
	 MmrCGYHPZ911Jp1LMMoNI8Am1OHIuiE3AbAL7jP0tSAyw2oRxxZiSV5lZQ4+a1ENDQf3U
	 4xXJuzU36pwtWgm/coU1g6qY9cUnHexNxC7ztEynUJ6t88ZeE3v81znKe0/qc2dTawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117440;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y5mYUdtMhmqTCj5O3G1xw21n+QEYRO8vaSf6/R/mVFk=;
	b=ngqVw6y2KVsDlmFuD9Il+ukLmLw1uu0QwXcQvBDDnklnuBXFVROZNAchrSbdgLU8dr+h
	 6qf8Y54utw13ZMkkdJ5bimwtO19+2cjQzrsEkSvq/vFHvMzqsRkSLn5hOaiLAjmoAkT8q
	 LowT9A/R8HDizPi4r5cOpvyE/1NCsKl2GyFQTa+D5UOaSDgJxyjyLdjpn6YzC8zr/9YJ+
	 T4m/zIDFStDk9jQeByQthXl5VVEi+T4uvQsZLrnUA0tMD+QsIJxBupwKskL/19GrA3JJ6
	 XsH7qQhrjzVBJiPUQteHL785eBysm+N1tUjmvwVWYWotFxy2Jkac8cIG11Kgg3G0ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rdBaw6IM;
	arc=none smtp.remote-ip=91.218.175.170
Received: from out-170.mta0.migadu.com (out-170.mta0.migadu.com [91.218.175.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CF9606A321
	for <rcu@vger.kernel.org>; Thu, 24 Dec 2026 13:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87CF9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rdBaw6IM
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YcZMZFs4ow8ZGMbHIVRUKaBDQX+AVmSkwg3Le4yUatY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798117437; v=1; x=1798722237;
 b=rdBaw6IM17XTt/4TCEcxjJPpxtJSotKtk3DIVVldprUMMQjcr+Z36CVIU6DBPnQzZhUTerPO
 D0y1DUg03Pd1sFL+s6DtSqzsiJnDlqyl2Vut1P/qMVd5+YXrz74XjCHgIIrJuNUUig+bHxOL5Bu
 uGWQ1MRMNBT1Vl2AgnseTc3k=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 74cedec633a74343;
	Thu, 24 Dec 2026 13:03:57 +0000
X-Mizu-Trace-ID: 74cedec633a74343
X-Migadu-Flow: FLOW_OUT
Message-ID: <0b629cb4-b176-4f2c-97b2-b37899b827ed@linux.dev>
Date: Thu, 24 Dec 2026 21:03:49 +0800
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
Subject: Re: [PATCH v5 0/2] Add RCU docs Chinese translation
To: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn, wy@wyuan.org,
 boqun@kernel.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 paulmck@kernel.org, linux-doc@vger.kernel.org, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218132107.5357-1-xiongwei.song@linux.dev>
From: Bruce Song <xiongwei.song@linux.dev>
In-Reply-To: <20261218132107.5357-1-xiongwei.song@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Experts,

Could you please review this version? Thank you in advance.

The translation might not be 100% accurate, but I'm confident with it. I 
proofread the translation twice myself,so I've eliminated most of the 
translation mistakes. And Dongliang, Weijie and Boqun also helped to 
correct some mistakes, I really thank them for the help. Please consider 
merging the translation.

Thanks,
Xiongwei

On 12/18/2026 9:21 PM, xiongwei.song@linux.dev wrote:
> From: Xiongwei Song <xiongwei.song@linux.dev>
> 
> Changes in v5:
> 	- Refined some translation as Dongliang pointed out.
> 	- Changed the head commits to the correct ones as Weijie suggested, and
> 	  followed the way mentioned in how-to.rst in the meantime as well.
> 
> Changes in v4:
> 	- Keep RCU-Tasks, RCU-tasks-trace and RCU-tasks-rude as is.
> 	- Keep volatile as is.
> 	- Remove author info for both.RCU/index.rst.and.RCU/whatisRCU.rst
> 	- Tiny improvement: "volatile转换" -> "volatile强制转换"
> 	https://lore.kernel.org/all/20261208140348.8057-1-xiongwei.song@linux.dev/
> 
> Changes in v3:
> 	- Some translation improvements.
> 	- Deleted unused label.
> 	- Fixed indentation warnings.
> 	https://lore.kernel.org/all/20261126132802.6627-1-xiongwei.song@linux.dev/
> 
> Changes in v2:
> 	- Fixed build warnings and errors for both RCU/index.rst and RCU/whatisRCU.rst.
> 	https://lore.kernel.org/all/20261118131636.5131-1-xiongwei.song@linux.dev/
> 
> v1:
> 	https://lore.kernel.org/linux-doc/20261113013054.5662-1-xiongwei.song@linux.dev/
> 
> The following 2 patches are adding RCU docs Chinese translation for the first
> time.
> 
> Currently, RCU is not listed in TODOList in subsystem-apis.rst. I propose
> adding it.
> 
> Thank you
> 
> Xiongwei Song (2):
>    docs/zh_CN: Add RCU/index.rst translation
>    docs/zh_CN: Add RCU/whatisRCU.rst Chinese translation
> 
>   .../translations/zh_CN/RCU/index.rst          |   44 +
>   .../translations/zh_CN/RCU/whatisRCU.rst      | 1212 +++++++++++++++++
>   .../translations/zh_CN/subsystem-apis.rst     |    1 +
>   3 files changed, 1257 insertions(+)
>   create mode 100644 Documentation/translations/zh_CN/RCU/index.rst
>   create mode 100644 Documentation/translations/zh_CN/RCU/whatisRCU.rst
> 

