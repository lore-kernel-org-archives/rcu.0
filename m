Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888079;
	b=JfxhYfw5VoR5tpqouw5++XAt7OdQs/zYWHKnK0AaWxrXaYs9Ip4dgMgfhlBM2rIq1yMD
	 y1hc4XCO8b1bt3X5D1yKK1dhVaw07mBFw8FiEGvrLrjBETGWE6QZMZS0EI+QaODk389pz
	 g2vGBffnmCA3QkFCbslul3PbYTNB2UaN7D6Qxj8GwTOl9z4qBkxgyZFUopv7XvpA5kOz5
	 Aajj5SzRhM6OjM+SkSoOemj+HKrz1gcwlW6jixfXtE8vn0DL7s4+uBz3XCU3DcP2zGa60
	 NVoRh5/jOG1aRf8FqYhqLhX6beUthAqtUPkkk4QNGgTsZ66Thsd6xAvdi7mfaiAYuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888079;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=J68NcBwVZP3xrVPfvjXeUdGPKR2TVV5oJz+/MrIz0AI=;
	b=4hvO/hmWRkx6NsCtAelocDG5rdkIRvXy/lHDd3zZuPLc3eh+mtp4vfXRPqTYRfwnoYRe
	 VTVuG9VEYgmKFTM07/jGTLv7fLgGDdcAsTUDNpUOKqvlNhUPJWYFI8QVW8e2E5acMeEjm
	 95MHuKb5VOqTN6B3VFkaFY+oauyFZQjyHQJb0QMfYTZxXjg/obOr/zwmx4SOLNtw+BRtc
	 h9Y4J+ophOpdXTAVID2Cjy02xgJHS0XbrlIoQszvj/WIt+bZz1Y1p6kZs1MN0nezz3S2l
	 CJapl/xK911vPv/jwv8Pxo0E4ZMvXsepRrO75jjW3hvyqb4cOVtiOJoo1fbDbK3bEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfOt9A7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84B9606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 21:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfOt9A7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3401F000D9;
	Mon, 21 Dec 2026 21:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888079;
	bh=J68NcBwVZP3xrVPfvjXeUdGPKR2TVV5oJz+/MrIz0AI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ZfOt9A7v7iFRKZzGmFFeKnPjThrKGbfuIlbzdaUXilgrfjHcy+JcttXV1U7Cyr9P1
	 bytSizgu+ySsM0TvSzXDf00BZaNqZ3B67UA7Cw6opN2GMk+Gz1wa0TEVK3wNJ9nvZf
	 piDMFAKjirkUJwSrHUZFweU4a9lhSDGyn9uSGjFOaZOTQxgJmayFFAVmMO+S7dKwPS
	 t2VwNnxJMec/XWwk+MQq5PdVzduzrUB4+fvrB25MigLDcgZWpti3RToE46AWGWMCOY
	 GUyNFzuw8JPWOZnoWOMR0hoIQXYEv/ZcNiY8bvOblI6Gatz2fVHlaANkqku8e/DE4N
	 srdNPinmm87Cw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC2E3808236;
	Mon, 21 Dec 2026 21:21:19 +0000 (UTC)
Subject: Re: [GIT PULL] RCU changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <179659958515.2996472.8103762685130308603@kernel.org>
References: <179659958515.2996472.8103762685130308603@kernel.org>
X-PR-Tracked-List-Id: <rcu.vger.kernel.org>
X-PR-Tracked-Message-Id: <179659958515.2996472.8103762685130308603@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git tags/rcu.release.v7.5
X-PR-Tracked-Commit-Id: cb96952118442a5590e7f323bc0f7d982ff89643
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cc6dc53be2ebb526e53f1db22371f4cac8cf23b8
Message-Id: <179788807810.408610.7177743215491465217.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 21:21:18 +0000
To: Joel Fernandes <jfern@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, rcu@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Puranjay Mohan <puranjay@kernel.org>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 06 Dec 2026 18:26:25 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git tags/rcu.release.v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cc6dc53be2ebb526e53f1db22371f4cac8cf23b8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
