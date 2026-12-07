Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663496;
	b=a050pPY4yFT2bKy4GbPnRmn9D1ZYxqREMB8qSO7fOYzAud8cM18DERjrSiJqYtLKRHFa
	 QdA5k3Q3EPUv2IwduNYWNAju7ocxRAz59+TPrUcZCcH5L9QbYDCcLg6d9p6o4TDGVj9mJ
	 z+4Nks7CDESDZwIYPpJ5otzu43tyX7OtieUs4gzmFvicgak2FLVJIp88VUzyiX8Z4j3Wj
	 20HGQy3q4CsEQltgOQ+UvIif4T2F68jTCo2cdAlpWlZn+0vPLGQ2/VihQIkWXjEEfy/7h
	 V1yQS4Bdm+iktOTe5nLpRjcHCf506H8HdenNNvmytxNEh1O7wjyO8k3V9O293T/ZInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663496;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=kaxfSzO95F8fsKNQUQ5ttFmjnJkq+MzPxqh2oGdsOzA=;
	b=mg0xtigHnD7pN11yjEE4r2dA1Zq1Br6vnxsHDrhhnDJTxeARfxCZwAOKOYRz59NfvXHd
	 DeKdb0S87da9oKdtjhslufBynoEHlbv6tW14TurpvCrVh6vKS5zgNnR/8OzXjxzLhoMFr
	 aQxRbZhvqnLhkx+W0/rk26AEOfgXR7/CMNIPT4AyBCQdI2d6LuELMqV0m5GVHPjerWHW8
	 fhvHKCHfW8yD0qjnYSzoeSHzlxVTYxmlr40sdrMSY4pJNpiYiZEam4anUkCZrB9lMAef7
	 wYj3TDDmqLftZ2Hrl0AXX6xCFan9p28Mnp/6HT3eD8OZkjxPssKOxnQ0jCIM/vQu14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCMC+pgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FE5606A696;
	Mon,  7 Dec 2026 17:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCMC+pgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A541F00A1A;
	Mon,  7 Dec 2026 17:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663496;
	bh=kaxfSzO95F8fsKNQUQ5ttFmjnJkq+MzPxqh2oGdsOzA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PCMC+pgIGMQ8riYJg6XdmceM91FNbPIDbrYG6AhFwL5sJXWVDftkRxGHi4POXuGAw
	 xYfMCq5xcrtwB3yjrk9irQp0zqVw0GynX5lEu7tSczvpJCC0WabrNEYmtnkpGJZVE1
	 l0RZTv/aERg6PyGJYE7mQv7tdhPxLrvfYZKDIcVTbiTViuHn78wMa8PvE3AzMCDgl/
	 vwOY4LQG+4jLrCmoWtjiMewG2iMfQfsK6hwnsi58kwhm5oR8GmClKbEZq1JSokTzhM
	 OomXQfqYXyvE1flj82m/NRMad/UeE4ytrWkqzZ68PgzzSuHeo9xYEMRZKdh6zKQhZQ
	 fK3o/oF1i5+lg==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.phl.internal (Postfix) with ESMTP id 379E0F40067;
	Mon,  7 Dec 2026 12:11:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 12:11:35 -0500
X-ME-Sender: <xms:x-gWa93NiIpGfiW2mCG7YKTobShzQ_AIUDgKViFqBjkXdjxSoOGGKw>
    <xme:x-gWa3wotvCn003BORmwozpv3e3HWvJdFnxNeogOTlZeuA9qbauDs1crP-PV4pGNh
    h2AsMJ0XK-dsd7XPi2oUFUHHmmbLS4vARUJWrR2txA3Uv_XoqUCA9A>
X-ME-Received: <xmr:x-gWa2jytccvirmHv1fzrRfTHUcy2tomvjUgFLDo1jGUa0QPr-r5VPSigwy95VXqq7A39Ft5uR1oytFVWOHtIvQvps3q8hDt>
X-ME-Proxy-Cause: dmFkZTEM3aHvesKzT5HUv4nGSB59+3Onb/hRhHQdiZkGoTxzRK+z5deOhkzB2469BWPxgu
    Hv+Ad6DzmmJzXLW6FOdO3QlikBywfcBV6FD5b2UqoDAjrFMUnk88hUQNDSFSoba0WXmtF+
    mP/E4stX+inr6UcdE5MKyw0YoLyBwBnXS+/TF7a/Zi5B2UBgo19o5idHcSGeBCk8F632Ed
    T2wQHTxkzGC//D09sm9BHVwv+GLC1huKAnfWx1DQrtk3ECfLA2pxf6d1z6AWWttdKgqtnf
    vuXn0I3GBOhtLVgPAy/MLtEWuXQh/3rCHZmermCsHiMoU2Zq13q8BGsTZt5eNM1DP6AWJW
    t/M94JVXtMVVj9Y4/DsehuRHlgv8SC7GeMFm7m2qHQGyKkDHvZ+WYfwwVIW6yMWlMV3V5z
    NI+kQFWPjT8fYh0uwUYWMR6BfeOBBPSht341m+HUajKcBdodh4ojgCOfsy2m1tSwbEQb8B
    d2TU2MMhtryj9g6K1UaxbfGbQAwU4MHWWF8HiIh3QDcLdm5+hmoNQothrmR0IpCXXdAiNC
    m4/IUZiI75MpQee7mQ6NyNZ1t72MfxlitXCmozpAsN8BiSh076QU7SphwZbEUymM3HvhDA
    96x0xuHUwA6qePHRDzF3AWtRJGjehbTLakMb7IP+8JWA0giutxQ9Y61dtKSg
X-ME-Proxy: <xmx:x-gWa8PtoVhpY4u8mjOZhVpKNpVQ47u1I7foq13nZBv9QxtYrEXCEQ>
    <xmx:x-gWaxf2vaFhS8VwSOswiWp-5_E355WBHSV55MhVv8Lc2ryl4NwGXw>
    <xmx:x-gWa-ywTPb8aBdnAi9ha8mNJLqG0qvg_YRFnzbc-FL2pJPS0nlp0Q>
    <xmx:x-gWa-3vpmnqcUqDb60j4spa3MjowiuFf8SJJ7bjnOpIxWc4rBHOgA>
    <xmx:x-gWa9eV_-wTvVglAi9H6e2feWJeKeH5QXIEOT0dYA1nZMwXCavh1q_o>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:11:34 -0500 (EST)
Date: Mon, 7 Dec 2026 09:11:33 -0800
From: Boqun Feng <boqun@kernel.org>
To: Weijie Yuan <wy@wyuan.org>
Cc: Bruce Song <xiongwei.song@linux.dev>, alexs@kernel.org,
	si.yanteng@linux.dev, dzm91@hust.edu.cn, corbet@lwn.net,
	skhan@linuxfoundation.org, rdunlap@infradead.org,
	paulmck@kernel.org, linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axboxZp8RSKCdemM@tardis.local>
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>
 <axZaronCRlHyYms3@wyuan.org>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axZaronCRlHyYms3@wyuan.org>

On Mon, Dec 07, 2026 at 03:05:18PM +0800, Weijie Yuan wrote:
> On Mon, Dec 07, 2026 at 01:29:43PM +0800, Bruce Song wrote:
> > 
> > 
> > On 12/5/2026 1:41 AM, Boqun Feng wrote:
> > > On Thu, Nov 26, 2026 at 09:28:01PM +0800, xiongwei.song@linux.dev wrote:
> > > > From: Xiongwei Song <xiongwei.song@linux.dev>
> > > > 
> > > > Translate .../RCU/whatisRCU.rst into Chinese.
> > > > 
> > > > Update the translation through commit b3eb16109ae1
> > > > ("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")
> > > > 
> > > > Signed-off-by: Xiongwei Song <xiongwei.song@linux.dev>
> > > 
> > > Thanks for the patch! A few comments below
> > > 
> > > [...]
> > > 
> > > > +synchronize_rcu()
> > > > +^^^^^^^^^^^^^^^^^
> > > > +	void synchronize_rcu(void);
> > > > +
> > > > +	这个时间原语标记了更新者代码的结束和回收者代码的开始。它通过阻塞
> > > > +	直到所有之前存在的RCU读端临界区在所有的CPU上都已完成来实现这个功
> > > > +	能。需要注意的是synchronize_rcu()不需要等待任何后续的RCU读端临界
> > > > +	区执行完成。例如，考虑下面事件序列::
> > > > +
> > > > +	         CPU 0                  CPU 1                 CPU 2
> > > > +	     ----------------- ------------------------- ---------------
> > > > +	 1.  rcu_read_lock()
> > > > +	 2.                    enters synchronize_rcu()
> > > > +	 3.                                               rcu_read_lock()
> > > > +	 4.  rcu_read_unlock()
> > > > +	 5.                     exits synchronize_rcu()
> > > > +	 6.                                              rcu_read_unlock()
> > > > +
> > > > +	再重复一次，synchronize_rcu()只等待正在执行的RCU读端临界区完成，
> > > > +	不一定会等待任何再synchronize_rcu()被调用之后的临界区。
> > > > +
> > > > +	当然，在最后一个之前存在的RCU读端临界区执行完成后，synchronize_rcu()
> > > > +	不需要**立即**返回。首先，可能会出现调度延迟。其次，为了改进效率
> > > > +	很多RCU实现批量处理请求，这可以导致synchronize_rcu()进一步延迟。
> > > > +
> > > > +	由于synchronize_rcu()是需要知道读者执行完成了的API，所以它的实现
> > > > +	是RCU的关键。为了使RCU在除了读密集场景之外的场景是有用的，
> > > > +	synchronize_rcu()的开销必须非常小。
> > > > +
> > > > +	API call_rcu()是synchronize_rcu()的异步回调形式，会在以后的章节用
> > > > +	更多的细节描述。它注册一个函数和参数，在所有正在执行的RCU读端临界
> > > > +	区完成以后调用，而不是进行阻塞。这个变种在不允许阻塞或者更新端性
> > > > +	能极其重要的情况下非常有用。
> > > > +
> > > > +	然而，不应该轻易地使用call_rcu()，因为synchronize_rcu()通常使代码
> > > 
> > > 轻易 -> 随意
> > 
> > Pesonally, I think 轻易 is better here because "lightly" in this
> > circumstance basically means "轻率地，随便地，不慎重地", while 随意doesn't
> > have this meaning. Could you please share some detials of why you think 随意
> > is proper?
> 
> Although I feel like there's no *that* much difference between these
> two, I think 轻易/轻率 is slightly better, if have to choose.
> 
> I read "should not be used lightly" as advice to think carefully before
> choosing call_rcu(), especially given the point about update-rate
> limiting in the next sentence.
> 

OK, I come around on this one. 轻易 should be good here.

Regards,
Boqun
