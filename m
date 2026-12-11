Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970350;
	b=23yXLMGUFBS1ZJ7OX5surEaBlMcOjcBzNPT1ucWzzwJhdT8ZiOCD7xyXKWpRkzUfVLX0
	 NU4Hz4TvfY5A2b70LQRiRkNIggkdC5Rm0cjkXgsAR681a9sutspvsfTqCuX2vwP6RZXBq
	 El0cjxrHmv227n2VsMNei38VFSyXqjmx9BJm3CpVtISbI3aAk6R/UCyMHYGcd7Yf4++9+
	 ko8oOd4M+I2GISeYH26LhXhZfzA9gVzMrGcP17KjJQioaie8nDylETCbm6SQdVwqk2Zmq
	 Iv8Oy6QhDTHqKIanhtugpXJgHTWhRSNfhFyHbg6xPyjSmRUX7h2iQ/XbZ3ozLBbNLZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970350;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Date:References:X-Lms-Return-Path:
	 Subject:Mime-Version:Content-Type:X-Original-From:Message-Id:
	 In-Reply-To:User-Agent:From:Content-Transfer-Encoding;
	bh=jmAYt2ezmNZLVbMgrHee/hiuM0De6kGqM2+OBXGV5lI=;
	b=IXgH+Ct+jSwDLPjJ5zAsJIH4UlrIqtSJcrFzJ9aezZWYlbsjgzpOYNXId6g8LlbprH4g
	 1swTDz23Pp5chbxRwcrd7mwFjqELj6yv0cix3KYkwQe7dIEqGM/w09tMFdLdYWjQwNpcS
	 eA+/4pF8EJVp827m2u2MVqsrHQbrg2HlyghHEoPQanN6Kd5tuKenRLIIy4QISBtvnIrlA
	 0iMv7PbFrwpgtEPMDfVVE4rS8ARF8IzWNzF/M7qQ0tIg7Izwg/Al89PrvFfuSgye1nX9P
	 lHTNdySAvJvYXzTDGd+9QRzZo1KE9RI8TjXwnaqiZcdMMxFFCn+urSSs8rVLgQViffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="WaFx+cn/";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7AE606A339
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 06:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7AE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WaFx+cn/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796970338; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jmAYt2ezmNZLVbMgrHee/hiuM0De6kGqM2+OBXGV5lI=;
 b=WaFx+cn/6b9cO6MMlhu6qrpazUa2ehQEpEn1tIiKeqBR9EgZbmARrql7LxjfCMU6mLm/Zw
 r5xEHaP2DeyaqNTS4Vs2PXLGdVxhWp8wBEvpgu2sLAj60NTlXDrFh3cgRjGOzNRyTEKJm6
 CKZ+IbH5Rl04Z/u/M/nABMDiwDCtmNYc9ZDwihRwZIMfbzG8wpFymjRn0ZeEGx7Ys1oYJD
 W31Akncj+Gnwu/LAbldp29fHxh99n7HXHG1C4sTicv5WiEowtIr3MbR4HanOBfBDePto1Z
 lrf/+TfkpONUVP7OZo0+rXpS1DgBuIyT0u6twfUCBH8m3WG9Ycy3mx/GYdgBeQ==
To: <paulmck@kernel.org>
Cc: "Josh Poimboeuf" <jpoimboe@kernel.org>, 
	"Peter Zijlstra" <peterz@infradead.org>, 
	"Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Frederic Weisbecker" <frederic@kernel.org>, 
	"Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>, 
	"Joel Fernandes" <joelagnelf@nvidia.com>, 
	"Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, 
	"Uladzislau Rezki" <urezki@gmail.com>, 
	"Steven Rostedt" <rostedt@goodmis.org>, 
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, 
	"Lai Jiangshan" <jiangshanlai@gmail.com>, 
	"Zqiang" <qiang.zhang@linux.dev>, 
	"Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, 
	"Petr Pavlu" <petr.pavlu@suse.com>, <linux-kernel@vger.kernel.org>, 
	<rcu@vger.kernel.org>
Date: Fri, 11 Dec 2026 14:25:10 +0800
References: <20261210045103.26247-1-zhaogongyi@bytedance.com> <e953779b-3515-4350-96fd-74ab8e82421f@paulmck-laptop>
X-Lms-Return-Path: <lba+26b1b9760+ec3ea8+vger.kernel.org+zhaogongyi@bytedance.com>
Subject: Re: [PATCH v2] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Message-Id: <f35a9c05-b321-40cd-b58c-0521ad4a6609@bytedance.com>
In-Reply-To: <e953779b-3515-4350-96fd-74ab8e82421f@paulmck-laptop>
User-Agent: Mozilla Thunderbird
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit

Hi Paul,

Thanks for the review. Yes, for this ORC scope, if RCU is watching on 
entry, it remains watching until the guard is released. In v3, I moved 
the entry check to unwind_next_frame() and used static inline notrace 
for both helpers.

Thanks,
Gongyi
