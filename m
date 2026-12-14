Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252058;
	b=3vc0X4oNAoDnmEcoeFiBN+NIRG07DrKif87FbhaUyVCp/qphpvapYmqdstpjjsktMfSN
	 VZDBZDQG/gZb49ogg0Eoz+OavOW1waiej4BSfei6KTfASWx9iVG+UFeYFgX1Q/6vzTNpO
	 Oaufwd3mWijQQXJROPPE0J6ZVdKBPKNmYU57gyn/hBWq76RQVchC6HYo1nj435ax5D8E8
	 lJYBWqsEb6y2w/JS5zHLUwTqizoqbJfm5jgyczP/X/mbuZYtwOX8mfD0v+NxCW6uhatRw
	 9RVXvgt4RBYkiNeQXzlMj3YPGlqtDuE+nPe4ZETM4pW2MgRoa/mAYocvLyVsL9PpLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=eymXnJ1w+gzKZNgncPYncYQvH0cAGKKPySq+EWvv+Ak=;
	b=d0LFGf6372Cv7JB9ZCiUaHFrnZUbXPbVPdTnfNPIJQd7HqngvhJQZOmdVJjdqYn/5B+g
	 HWMapbxLW1Uz4VSblElt344TlHHwAdKRmageNHLud0ySLOWISdSWfyk1RIq8CCDk5zE6J
	 aZNlw4/gD+Bvox374LYG17PRm4iigm55pTpmStb0kbl/rh5wMHIkfUjHU439N9tC2a4yX
	 GZEasQ0ksJYUlOCzZ61bWq3EwX1ROBs5apYNEu84kqGv+QKVLb19AUht5+BGTkLSaBGpg
	 /TzWc4Q2KZXI+DKU6i7MBkxRtPcU6yEvydiqI0Z2tZ/LJt1LqM896HwT1rWJV0Tq/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wbAnaoEb;
	arc=none smtp.remote-ip=91.218.175.239
Received: from mta0.migadu.com (out-239.mta0.migadu.com [91.218.175.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEA7606A31D
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 12:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wbAnaoEb
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OxXbPCH/rLRK9LDwpFNndyo3xEYLXGYHkxoht/R8SpQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797252054; v=1; x=1797856854;
 b=wbAnaoEbOAzjS2eAz+CQmc4ScSfFwr9rs0Jvwfw+k342arScNFdsPKqrQiO8siK6rn3MjT/P
 Pui2RwN11XLlDb6+gcLLaETfGR07LOkeEPGPeuiRynqPbqNj4blolPHGbFgL56Tj6NWETr13oDK
 Fdl9uQY0xxW/vsuwtXKqN8kE=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 92211f785b37cf53;
	Mon, 14 Dec 2026 12:40:52 +0000
X-Mizu-Trace-ID: 92211f785b37cf53
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Date: Mon, 14 Dec 2026 07:40:42 -0500
Message-Id: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMrjH2sC/x3MQQ5AMBBG4avIrE3SNoq4ilgUf2s2SCsixN01l
 t/ivYcSoiBRVzwUcUqSbc3QZUHT4tYAljmbjDK1NrpiD3ewj8ANDjvXdrSTtgataihHe4SX6x/
 2w/t+l7LwA2AAAAA=
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

freeze_super() waits for three RCU grace periods back to back, one for
each sb_writers level, and they make up most of the time it takes to
freeze an idle filesystem.

Patch 1 adds rcu_sync_enter_nowait() to start the grace period of an
rcu_sync without waiting for it. Patch 2 uses it to start the grace
periods of the page fault and internal levels when the freeze begins,
which halves the time to freeze an idle ext4 or xfs filesystem.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      rcu/sync: Add rcu_sync_enter_nowait()
      fs: overlap the grace periods of the freeze levels

 fs/super.c               | 17 +++++++++++++++++
 include/linux/rcu_sync.h |  1 +
 kernel/rcu/sync.c        | 20 ++++++++++++++++++++
 3 files changed, 38 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-freeze-gp-65b5c152e807

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

