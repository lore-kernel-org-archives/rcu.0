Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600098;
	b=smY0/TM0e32XzitF19193CXGj35IrBROgmb+wgVkVc0phIyShghkUFP4CAPCza5b56uz
	 Iq4UnZKPgmyWXaGZmw39nf9y8Vl7nmNkm0Qy3DUi8VTB54jJtcxFzG/fe5dxnb+MfIpfO
	 DzYICZzT2cyM4nFFertkDCW/bUjavK7QpF8XOYUoP1qrEeHtJ/wk/usMBtiJkSZrzOygD
	 UNIMCyIPa0/lUI7wLAbp2CtZM79E2DYY5DMgARYXu674kuZMigkli/OnCvYOTNhis4qCP
	 oCyIaPdwelN8yIgKg1j3OMsN3lfm+qkdnAXPd03GT/KcYn/Pjiqh0f0Hr+d201GgVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600098;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VaXv77QsRF4ZpuVYNYa9K6D/HGfW9yY2r+MUZrI9UTM=;
	b=LpwvIQrWzvj6j7WtDCdHeu7aJ5SDl9iLYROxOGMfvobWTHLC7lt2wEn3MGP6fczGUZw3
	 JHUaCtsIzWqtOwl2Yc48UR4fx37ylRUPrmYEm6QgrykkEZdyB03f9Gx1b42xFnprVJCji
	 Yr63V1FMDNdPTJ79vP+YEGcCxKuBXYaL2Qhs2w7wTwMiobjNlcitaFPm8cmLXF5JzHRo+
	 dw7G0NC15boNDyzEa9t6YjD44IB/EkxATdnob4TllHx8yfotFrSaUyI4eTZWBjAMf23nf
	 WuWREcyOw+gG1kpw8I3rbm+y875S8eieMqnnkME9k3zPw5lu29XA8KJPLXdLyZGHsaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="i/CypYPa";
	arc=none smtp.remote-ip=91.218.175.71
Received: from mta0.migadu.com (out-71.mta0.migadu.com [91.218.175.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F67606A698
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F67606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i/CypYPa
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=71rW/jNqhXivo827ucDhN0HHVTpFKO4hcamkwfXBUwA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797600094; v=1; x=1798204894;
 b=i/CypYPaXP/ucbsulZ6oHd1/02tu3mLiWrP/J3MW88dsYk70Q6lzkEXK4+b2lVeOa8t+cYuv
 nkB2uPBvdPUewCaLBRyQduam2tKSEbD/usfU/vTqAuh/jj6rOvg0U7Uljfw6iSr2SoxcALjJU+q
 yb/xXx2PU8adZkPSo//gYBHk=
X-Envelope-To: rcu@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 993722ec3cb04c43;
	Fri, 18 Dec 2026 13:21:34 +0000
X-Mizu-Trace-ID: 993722ec3cb04c43
X-Migadu-Flow: FLOW_OUT
From: xiongwei.song@linux.dev
To: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	boqun@kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	paulmck@kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiongwei Song <xiongwei.song@linux.dev>
Subject: [PATCH v5 0/2] Add RCU docs Chinese translation
Date: Fri, 18 Dec 2026 21:21:02 +0800
Message-ID: <20261218132107.5357-1-xiongwei.song@linux.dev>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Xiongwei Song <xiongwei.song@linux.dev>

Changes in v5:
	- Refined some translation as Dongliang pointed out.
	- Changed the head commits to the correct ones as Weijie suggested, and
	  followed the way mentioned in how-to.rst in the meantime as well.

Changes in v4:
	- Keep RCU-Tasks, RCU-tasks-trace and RCU-tasks-rude as is.
	- Keep volatile as is.
	- Remove author info for both.RCU/index.rst.and.RCU/whatisRCU.rst
	- Tiny improvement: "volatile转换" -> "volatile强制转换"
	https://lore.kernel.org/all/20261208140348.8057-1-xiongwei.song@linux.dev/

Changes in v3:
	- Some translation improvements.
	- Deleted unused label.
	- Fixed indentation warnings.
	https://lore.kernel.org/all/20261126132802.6627-1-xiongwei.song@linux.dev/

Changes in v2:
	- Fixed build warnings and errors for both RCU/index.rst and RCU/whatisRCU.rst.
	https://lore.kernel.org/all/20261118131636.5131-1-xiongwei.song@linux.dev/

v1: 
	https://lore.kernel.org/linux-doc/20261113013054.5662-1-xiongwei.song@linux.dev/

The following 2 patches are adding RCU docs Chinese translation for the first
time. 

Currently, RCU is not listed in TODOList in subsystem-apis.rst. I propose
adding it.

Thank you

Xiongwei Song (2):
  docs/zh_CN: Add RCU/index.rst translation
  docs/zh_CN: Add RCU/whatisRCU.rst Chinese translation

 .../translations/zh_CN/RCU/index.rst          |   44 +
 .../translations/zh_CN/RCU/whatisRCU.rst      | 1212 +++++++++++++++++
 .../translations/zh_CN/subsystem-apis.rst     |    1 +
 3 files changed, 1257 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/RCU/index.rst
 create mode 100644 Documentation/translations/zh_CN/RCU/whatisRCU.rst

-- 
2.52.0

