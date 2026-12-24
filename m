Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149068;
	b=44LW6ngGD0wuMKXABwNS9JyuaDBe543sTGZn1C0jr3E/syPsKGNSYDfvjb3P2G72A3vJ
	 +zZKyZkJpLs4Yfexw7fgQgMI+K+H2WEcYrf5b9dsRdM43GYidDmwHlaAPjj9uDULeNikW
	 u/R+yMeS9w541F6/C1WEDTpyZEnARnCcpjLTVysc7voObRSmBBFoWa9Hs8foYyNflmFrk
	 SITWJ4JOIZPpPKyUM+3uAI4sm9aln+bpVDlvxi4nXUsvam4iVMv6l6vyyDQRPFxochUnP
	 va4+0Xu+PbeAM3HiAvFqgsm5lZkz0kamYcf7skCDouT93kkh12B3eh2AdJRC7fvYxuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gSgaH1erRTY37dGbZLiw8KhGKOoVw2HGnKzECmQSMCI=;
	b=03U/joAwj+HHHDWPQr6AbF+h3KfLlisPZmmcxUTKkPv0zSGUwDLMcIIT/NyDBoh/AEpk
	 UUq2USK8GGGXLnAwlK1qKVQyjizeEC48z7iwUwWdQgKhHVyM+5ydspVaIQ3dmRSPo9cy4
	 fDUrUXyoe3iSiF8N5FZWQ7gQfzx88xfGLmhAfziY9NmTC18f4yRCjX7q1FFE3gj5SxflZ
	 1x7IAzYF80BKSpX/8oFm+PPuNWer7MOpA3u9NtwPsHl7UqVeVCraUf0UU+lPfEis1Q6Hi
	 RluQez3WHZTVa1F5HtnzAx0crFHf5ukHgbif7iTquQj8QSU4iR2/JzmP5ciAPJv6bTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKNsaDR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84B7606A31A;
	Thu, 24 Dec 2026 21:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKNsaDR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9111F000DB;
	Thu, 24 Dec 2026 21:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149067;
	bh=gSgaH1erRTY37dGbZLiw8KhGKOoVw2HGnKzECmQSMCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKNsaDR2LV1GnvOzmmKAfTgmQY17Geom/Kl+WiFip1kPMQHNi/UiNH0uTIB/lbUSY
	 huc/4+/u5jz7oI4MVspLJPveykrhdJ/+ua1wleCPZVKiu76uEGYzD3Lin1ufLMl2xM
	 ty2oU9WyreJ2s2NBLODrgARc+zfGEUWU3Q+T27VhelNsSAVamdYdUEQOAnXYNrb41k
	 riE49C7kGg2l3hSzi8QE7ozUN+LrBhwdIDOGDaaad4qtf0ibi5TMmsp0SE9VGySBUq
	 I7ouJM7k4hOtG+btJxxQc1Ac3IdvhWWBQySJDTEfBzIBDoi7d6QN4lVm2qmzIQbtpY
	 QU2MlukasIZXg==
From: Sasha Levin <sashal@kernel.org>
To: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun.feng@gmail.com>,
	rcu@vger.kernel.org,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 6.1.y] rcu: Fix racy re-initialization of irq_work causing hangs
Date: Thu, 24 Dec 2026 16:50:58 -0500
Message-ID: <2026-12-24-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022416.30554-1-takuo.koguchi.sw@hitachi.com>
References: <20261224022416.30554-1-takuo.koguchi.sw@hitachi.com>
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

On Thu, Dec 24, 2026 at 11:24:16AM +0900, Takuo Koguchi wrote:
> This is a backport of an upstream fix that is in 6.12.y (b672daa89d1a8,
> v6.12.43) but not in 6.1.y (checked up to v6.1.196).

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
