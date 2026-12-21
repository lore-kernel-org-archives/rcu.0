Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869505;
	b=49UT7C2qCIrjXThaxAY1T+MjCij767veCIyPd60OCE4K6TRg7FQdbL1apy3fsOxFlMjV
	 EfNNC8/wzSV504DEi9Q/kp9nYkylX0t4QUVIk/AL1FUvjzRG6lx4REKF1kHfdYmGu2smu
	 a9Jq/GuH0QiYtPKzA8tlp2O6XDrZDYJ77pcDmcMPAi3pUj1EqpysoGBkvujBNhgYI5B2G
	 VUTQ6CFuW9+D8adQg+QF7q2Jcne6pvTE5MUMCoXjliWKGCIwCKJJMMqXLsTv4+uMt0VRx
	 Sw19xkztuTlM0acqiaQRnDu51OngppaXoThvo6KETfsJee3yCzdKPy172kauwDgk6DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U7bo1lAUXWjtm88G6of3mzgVcqtHPHaRA/o0rZDjlhA=;
	b=H+eMWhvxAvMCv+tWFqcghUZ/BeH+6qQ4zdmb94x/TV+NKooYJLctkuvzswBLz1YNH1Ht
	 UkmCszmlkebjl/9aC++ef9RPSzc0n2jMtB2EQfhXBmOJrdROIlWi3vGhpuJy5bEoxxoSB
	 srs/1sQEM3q+DGMAabrStRqDcraSi6nm8g6478eAozKSH1s2+wtu/S4g0ibf058WJcwLl
	 trwkYFNIw4R5+HrweOtUxpTY58NnyjduJSEfxa5YpkOUby3yVqIH+dSFr0ofasSAB/eex
	 HrpAsAGmAt3Bf9HIBzEARKjUQoPNNAXm/1fH/SOSqg29GpcXunWtpdzJZY6Q/39hOLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJkGw1fb;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DF0606A338
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DF0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJkGw1fb
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1957588b3a.1
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869504; x=1798474304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7bo1lAUXWjtm88G6of3mzgVcqtHPHaRA/o0rZDjlhA=;
        b=kJkGw1fbq4kDV1uSoswVi1aGGFZXtAtwDADltirX7i6qLHjfxioP6pLLYCBzpXz2e8
         U7APH38sCu45Z34oXFA6pen8N2hUdtXoWQhcXZHUEP6wohDW90fWLTzjqnl7DVqXTSsK
         GAb/zfC2oQpseBT+cyU9wapPb8uhH9VSyhVE9DiQ2UHqKXpq9sL0L8XX+4HZAht/Es34
         vjqqyMwWQY8ONuKFZjQhxQatdc135GWBJHYeCUW5sONYo10NZh8/7W+yAaLuBchodCaT
         wbBKF3bTvtYYa2629T+ljf1mMklFY5xwtDRegj9oud66aOUdX3qDX5IijWfg6R5AEmPA
         tuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869504; x=1798474304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7bo1lAUXWjtm88G6of3mzgVcqtHPHaRA/o0rZDjlhA=;
        b=Mc+ZWPaV49yRwF/rrgQo1BNTQOWd0ivZiLtQ3cDPy5FhpgYVEyONz7Y2y/TuIYaRs0
         49kpB1+KqeGAu4J1baHKdCB4U/O4UNAD/2T0NimJuwghZw1iVEvbJMn5vmSM2Pe9j9SQ
         cr2GXgJufjSoc+kefJWmHvRPI1+Pm9B2hGsiEjsJidu+tr9+NmbO0NIz4NEfrG/3+tjA
         T1SKZ9wboqCr2fQoDHzMcMUGGaxbSnwz2CChlXE4D+4g6HXB7bDZOqpJrJMhTe1UD3Sq
         RdFd5jyWMnCGip9bzJcW4NndF3+HFuIDB5l14xOXT8+8ZDGdvZsHGTG5g3sFRnCtQZYE
         bU9A==
X-Forwarded-Encrypted: i=1; AL+hErFQ/ErYDamfXIPVNAzs0rOb4WvxK377EjK6BAOvZQti1JcFZ/mQmbDgYiRHPdXtG8Jrn3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeix1p+lIlb3EUq+Un/HJxJZrNYR2V/e3SRg3UHibilFFeOYVn
	0EETb3dmqQeuGFN0RCqtyu1sPMG0JfBE1IYi06TyvH9ViSE6TR2Vca7D
X-Gm-Gg: AZFdTZfvQ/hkk/c6Df7CGPMth4phcelMjHwTQb6MkMmVTjD6oAKIeELInoSbYl+8uKO
	+363yTwdko3hgtKMszGdDVx6S54ryejJxRc18GTViza59FwOhhEVdZkzA0J7A26CeVGo97AR4x5
	mnFVVlIAeWcZXBgozrsbNDBWpRxFlazKrfMwLzD8IdCFhlGl2ak7QAtXwa0Neuiea4xcafmLj43
	BUahG+PgjBSe9TOHNSZ1EM+ogUulZ8z9l2mQraBeoFP71OXzOfyCelCtKYY05DO7LJ9lMV27Hcm
	p2o0OeaV4VvOXmUcS5kaJLN8TTIGhesLb9N17L4BIZirCPYKV4Axpx1OzDCwXTPGfPYwKqaYgA3
	oGiMJOo1UlLhOvYPT4SBuVyZiDTJWhS9o0WDfOt3yAj54TkHAjmZjCg3IqFh7RaCKVUMntxzje9
	ZYtJEsVAzn6JoQSJT3yaZGfvE6y2eQ+Rm6ytqVpNo5Qslrmux2Mv4PV+1If7njC782irqnDJ26V
	dnCQrCwR1KjScLXXDEeXUFK5K8x2Yxv5lNVRUceiHM0xRdpi/CjRcrbV9FG6OOg6eEUVmWIjnui
	uTnL9LqK9c5T3ZvNV3ggBoD/MdtbJYfyj8NAGf0/8mtlLalixVLozP19q9sAC8DOM5FDvFmFY8x
	QHmgkJZvZP1CIdgQKexf8L2ADOHH5poRk/5AiC3PD+u2k5djzDKkLX5bh099wxVL8DWn5un++aD
	v2xd8RRegT/XjUOnIS9UbK8Ux3JbCl5LKjVzEPlaZ1
X-Received: by 2002:a05:6a00:2c89:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f246122945mr5589863b3a.47.1797869504047;
        Mon, 21 Dec 2026 08:11:44 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:43 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 1/9] hazptrtorture: Report setup failures in the verdict
Date: Tue, 22 Dec 2026 00:11:15 +0800
Message-ID: <20261221161123.1111643-2-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

When setup fails after selecting a valid torture type, init unwinds
through cleanup. Cleanup can print SUCCESS because the error counter
is still zero.

Count the setup error before calling cleanup.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index e001ee9e750a..951583ceb3a0 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -965,6 +965,7 @@ static int __init hazptr_torture_init(void)
 	return 0;
 
 unwind:
+	atomic_inc(&n_hazptr_torture_error);
 	torture_init_end();
 	hazptr_torture_cleanup();
 	if (shutdown_secs) {
-- 
2.43.0

