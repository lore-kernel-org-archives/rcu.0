Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596612;
	b=YEYJAf4/mM9OFaQLzVsxrGC7mtlJsatx9/bYYAD+fy7xizIGTzZ/0qTQ/Di+0Q4l9APP
	 2Cv4mSXNIMrtF3bzcxxbOIr9tyhnjLGHbamJ/HIMpco9qyiKSIPNRGNrrAzD6i8CmiXLo
	 lM4UdPppUl/ChkPMV7+got/30HZyqR1eMWO0x1tRXMw1MJ6/CqGuE7VfroSjXZ3Zu1mqG
	 fe+cH5RunzjKe4G2M8di2sKK6WMaQprUAdwx/eDx6Tww2qnyWQqf6LlDFaJk3fFoTLQOj
	 QotOINaFWk22+lV7Bz2ANjiG9edYkEjsaqnI4cgO0jQkzTOUzidaZkvKJRS4f4iNcnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1BiAtYOpLvgjTAA7+pj1k3hufIRo66tkt9dpTXl6psU=;
	b=jviLIWyv2wwouIEwmKN8PmNRsJcbDtIH6+VH00tqEn6tRCej27/N94Tn3tz9vNXvqqdP
	 kWwHSFeYYffPfMOo4bkHfTV03IVequ/5tUvdzd8xymnJ/v1Xpu0XIkn+LN+sx13tTFO1q
	 iELrdcYCptMgGlXxo9JxS4jUyYAv1pB4CPjb/qfy3Y+8CWczZdhGEkXnQ5uBimAs9AqnO
	 jZdJDbb8jkLuijzmMbAId3TmHpGFMnNm88tctQM5dmkhx+rzcaSeutO0/xDkl1YjA/Uvu
	 0qevZFfhULwkdf+aF3qfV5h/73v9q6mQg7NzBOZoXGxNJhawhr8hpYK6FWdglu2Tj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="QKuA/nQS";
	arc=none smtp.remote-ip=91.218.175.113
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45991606A33A
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45991606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QKuA/nQS
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mBe3XWxyO2MIFqlM3lAY0obg7PQ+gZCClcf5E2EAs2Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797596609; v=1; x=1798201409;
 b=QKuA/nQSReJdpMNT5E9LQYE5NaBtg6J3stXRpoB5HR/NBfXfgGGQLQQcgKaOK4urD3FDr0oI
 +xeHDMe/JLZQYtVRDsnN+WRXYZ/Jf2YnXe/ftLNGy82Sx7YlT9VpYeQlVJvkpX/BXDOUZdyxm+T
 5CnYEhLSVLB4L6/dmQ/ZS1+A=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 22966f743c311463;
	Fri, 18 Dec 2026 12:23:29 +0000
X-Mizu-Trace-ID: 22966f743c311463
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jan Kara <jack@suse.cz>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	rcu@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Date: Fri, 18 Dec 2026 07:23:16 -0500
Message-ID: <20261218122316.402548-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <mvvgym557dieppoctjlmxrh2du352tqog7no6cez6x3k6k27w7@75vusskzzl6e>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev> <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq> <20261218013046.3141417-1-qiliang.yuan@linux.dev> <mvvgym557dieppoctjlmxrh2du352tqog7no6cez6x3k6k27w7@75vusskzzl6e>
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

On Fri 18-12-26 12:15:21, Jan Kara wrote:
> I understand but neither of these seem like operations you do every second
> or even every minute...
[...]
> OK, the numbers are nice but that assumes quiescent filesystem (once you
> have to do writeback and transaction commits, I presume that's going to
> dominate overall latency). But what I'm really after is: What is the real
> world motivation of this? Do you have some production workload where these
> gains would make a difference to you?

Yes.  Our cloud takes application-consistent disk snapshots and backups
of customer VMs through qemu-guest-agent, which freezes every mounted
filesystem in the guest in turn and thaws them once the snapshot is
taken.  Guest writers stall from the moment the first filesystem is
frozen until the thaw, so what matters is not how often this runs but
how long each stall lasts, and the freeze time adds up over all the
filesystems in the guest.  That is the "freeze 4 ext4 in turn" row
above, 105.5 ms down to 53.0 ms.

Writeback does not take the saving away.  The patches start the grace
periods of all three levels when the first level is taken, so the
second level's grace period elapses together with the first, and the
third level's elapses during sync_filesystem() instead of after it.
With dirty data the freeze still completes about two grace periods
earlier; only the relative gain is smaller.

Thanks,
Qiliang
