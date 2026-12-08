Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738678;
	b=NMO4KJ3yePoiGzOFqgi4z2WHg3sUeSb9xG2HklSwQpIWKbhvRlMq6P98ZYjbEdfaYaeG
	 7sCc4eoQXozZFVtR3a1Yb0+mNvZ8IChOPTHq8kRwlel+DmdyCuXNoIUHrprpPKDmLfm1d
	 EdFLDIoyh9xsIrcYaEm0SNYMmCbVs1FnAmsN055lTnWU6ehKHMFq5fJ9R51Twl8h4JrA+
	 IqxEYn2f9G+yzE9lhecQPN/SfKccDdOfJ1ziB/mOBhI6rggJlVzi6WgqAukSyXMFmU2Dg
	 5Y7hQ3zbkaxFm8xtdtmozG4DF/1JDObwmwlcqPapjNiP9566jeONYBv0404meV6d63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738678;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+LF0X+gnhJ7J3shZH+5/q8EmRQc15egbqzW9bPbvDdc=;
	b=FawPdhsST6cZ6Yzwyj5y6eQoB16NwHonEHf6vLCbPzNGl8bOV3fSHeZySbhOaTj9Ybvx
	 Ox+ett/HgPknGbZbLTwpk90rQHueLtUkeOpwhfwimJI14pjnIlIGpdArb/obn4wS5jPqM
	 woCExHBIvTHEzdJfAhTKbeQcIRZlCfj7YWE1foxPlj9fECi2TjsqrPW476eQkx2ibnld/
	 zOEYGyyqWp04G3HUjq0SpbBO1e2H7FXMXaVsPsWk1L+bLh4LYbMerNIgWXlV0NkY9JVyY
	 9MXdSDFsoO+FvzW4r5k7QE43ixRTUsHlCdvs1t7m3If0a59KH0oFSHqOxfRhl4hDdyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hi0z3+OY;
	arc=none smtp.remote-ip=91.218.175.45
Received: from mta0.migadu.com (out-45.mta0.migadu.com [91.218.175.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4FA606A33B
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 14:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4FA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hi0z3+OY
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6n4Cyp5B8ar2y/vYVR56v1msMFQgXE/eoz9PEGpR3WU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738675; v=1; x=1797343475;
 b=Hi0z3+OYO+Qaw86OOIkE7v7ZUig8/qU4gJp1naHBfzRTrh9TdPVCkXUdLOGsfaSPwGbp78ci
 rELDos/ZP1PfzF6HUQJQ66h4c1okpPUeK4dIpHZtnQm+kOSrCzkUCxy6rHvFQ0vxiu7dGkF7Yge
 KE/J2bA8E7afxU4olMBKD3+0=
X-Envelope-To: rcu@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id f57d8d54023d1ec1;
	Tue, 08 Dec 2026 14:04:35 +0000
X-Mizu-Trace-ID: f57d8d54023d1ec1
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
Subject: [PATCH v4 0/2] Add RCU docs Chinese translation
Date: Tue,  8 Dec 2026 22:03:46 +0800
Message-ID: <20261208140348.8057-1-xiongwei.song@linux.dev>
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

Changes in v4:
	- Keep RCU-Tasks, RCU-tasks-trace and RCU-tasks-rude as is.
	- Keep volatile as is.
	- Remove author info for both.RCU/index.rst.and.RCU/whatisRCU.rst
	- Tiny improvement: "volatile转换" -> "volatile强制转换"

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
 .../translations/zh_CN/RCU/whatisRCU.rst      | 1213 +++++++++++++++++
 .../translations/zh_CN/subsystem-apis.rst     |    1 +
 3 files changed, 1258 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/RCU/index.rst
 create mode 100644 Documentation/translations/zh_CN/RCU/whatisRCU.rst

-- 
2.52.0

