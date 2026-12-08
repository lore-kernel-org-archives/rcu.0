Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738695;
	b=XFt/VeZfbFgNNLCmin0zYoXaAL7muCqXOGoLCLt7V8chCxbra38rX5uWf1EBi7++ZTJb
	 TtSPe2BH5nfSPyWAqBIapg4z7kxdAi6OJ0JaTYFEK/GlCSF87/jCHwCYxy2A4rYfaCEly
	 KVc+eQaPBSAMsSW8Ac2PC4EoyV8NH+4TCxxt120HAD0ifdu0LrEy8DkxwkPYQkLkxIzBq
	 pvodcF0B2hxE4DI9rjtwcjeMaq0UNqJOXMmIeli3dstRIWoprDKVBMuxIkUEnlKib/rVh
	 AfiglmnkzN3ORKR9x5UZVUUw+P9Sdp0gOLEUo3ofvtf7EcPHYqt3y7Q0apKqflqvaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738695;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsZZGPfDDb4P/4ReMRwtRjBxXPd8rKDWwAXHKKlweRA=;
	b=VGEauzKgg/eq5IkqIJh9RpJWJnB/KezZSloXOTkJQDhwV9F1YWVYuxcKk/yHtvoXRGz7
	 8ifFEV4PyQHUa1MO+GldyftsDx2A/g71Su6pewWDgkhfw4U2d+iChVjzJeuuvyP2wLDhp
	 24fP6V9cgIbMoGXQBuIMbBq0fbIy6Ptv7cB8YsNttVYraYPL7OkOP87krqwIZO12EWpqE
	 29av7z8dHe5+x2bLM0tS7vsNEi+YcnQ7LIN/83ROp2XBI4xsr7Zi8Eo1FtRnFsxnLrAMW
	 ryZN2tnAYKS+FkTXCfTBszC0+/IgibG3uXhbxjaElurkIANo8UsCSOXCvPO8c9hijeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsrLjrrN;
	arc=none smtp.remote-ip=91.218.175.54
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9E5606A31D
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsrLjrrN
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YnZsemh9Ge+OGLloKaDMd91qpbSIUmDhPvd5ySj9/XA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738692; v=1; x=1797343492;
 b=EsrLjrrNbf46rAPHiO4jHJIO/Nmz9JOamul1D2yssQTKuFWK6DxK8mJcXF6bvBvjDi/YiADd
 OHBnEQCItQe+6Ct9gmYQHlsIieDg0qwxzsva95pTWzKLj452XCZri2TAdaTyzXc5nmyO+uXAUYF
 rpafYBEFQFfHws4Z7sMN7qnA=
X-Envelope-To: rcu@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 762b5b461a1ddf1d;
	Tue, 08 Dec 2026 14:04:52 +0000
X-Mizu-Trace-ID: 762b5b461a1ddf1d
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
Subject: [PATCH v4 1/2] docs/zh_CN: Add RCU/index.rst translation
Date: Tue,  8 Dec 2026 22:03:47 +0800
Message-ID: <20261208140348.8057-2-xiongwei.song@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208140348.8057-1-xiongwei.song@linux.dev>
References: <20261208140348.8057-1-xiongwei.song@linux.dev>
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

From: Xiongwei Song <xiongwei.song@linux.dev>

Translate .../RCU/index.rst into Chinese and update subsystem-apis.rst

Update the translation through commit b3eb16109ae1
("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")

Signed-off-by: Xiongwei Song <xiongwei.song@linux.dev>
---
 .../translations/zh_CN/RCU/index.rst          | 43 +++++++++++++++++++
 .../translations/zh_CN/subsystem-apis.rst     |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/RCU/index.rst

diff --git a/Documentation/translations/zh_CN/RCU/index.rst b/Documentation/translations/zh_CN/RCU/index.rst
new file mode 100644
index 000000000000..6e4fc7919b82
--- /dev/null
+++ b/Documentation/translations/zh_CN/RCU/index.rst
@@ -0,0 +1,43 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _zh_cn_rcu_handbook:
+
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/RCU/index.rst
+
+============
+RCU Handbook
+============
+
+.. toctree::
+   :maxdepth: 2
+
+TODOLIST:
+
+* checklist
+* lockdep
+* lockdep-splat
+* rcubarrier
+* rcu_dereference
+* whatisRCU
+* rcu
+* rculist_nulls
+* rcuref
+* torture
+* stallwarn
+* listRCU
+* NMI-RCU
+* UP
+
+* Design/Memory-Ordering/Tree-RCU-Memory-Ordering
+* Design/Expedited-Grace-Periods/Expedited-Grace-Periods
+* Design/Requirements/Requirements
+* Design/Data-Structures/Data-Structures
+
+.. only::  subproject and html
+
+   Indices
+   =======
+
+   * :ref:`genindex`
diff --git a/Documentation/translations/zh_CN/subsystem-apis.rst b/Documentation/translations/zh_CN/subsystem-apis.rst
index b52e1feb0167..4488a97934ec 100644
--- a/Documentation/translations/zh_CN/subsystem-apis.rst
+++ b/Documentation/translations/zh_CN/subsystem-apis.rst
@@ -29,6 +29,7 @@
    power/index
    scheduler/index
    locking/index
+   RCU/index
 
 TODOList:
 
-- 
2.52.0

