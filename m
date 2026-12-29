Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549256;
	b=AVkSwwoyxCJi0Jh0JBNp5q8jKYgnqeRG1emx2uU8WnwSvKJEHtBgw/LSrn0ak3dwAFw1
	 Utr0N3km9diPMifzThZnkI9pdQrEC0TsdIMbmkHGwVaF6tdRZswmUnU+WLgozRbcwVB2P
	 z6pXfT7QfCc6OGwz+Shx8jxdI+rUCfD1PMlYiTKc5ksfhIccmc+Jwe+nE47TIRZN7Do9t
	 z3NJDr5dsVSAerp6VkLwz3AebnKsw1gfN8VcinW+mZe2jd1dGHGdXKlS6DihcwvN3TRer
	 hj+R8Q7hp+lVSbAXmVCvi4AeJ9HlFm83YBEZiRJtlGDXWVkZvrIe34TSMj3QTy2PBiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549256;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cWZb5o+XONigzOSRULkgC40+KC/edjO742P77b10NQA=;
	b=EdeOI9G2C9eLtNyn1HDpx3+pFh3wTsj0gpT9K6Ta0K+DUGgAL1243XJ45DtdU1udDGcn
	 4epg7o54wChZ52ByIS45UAf5oKjnUlYWQh5tD/EWNP2QsFTC69I9og4EQruSkKsMIaYsA
	 R4nWgNCPJprzYXVYqUj/T7FnpLacHDZfCUAQLnsIoYlOboP3FFy1eybIf5pM3ACwkCB3A
	 yjw3FdokWYhxA5WT3R421UZINjQ1ZFrnw+g5f8kvTRfWxIr+cQHgEDQnQRcSO54Lu9/6+
	 90qCZBxCEnuOPOhwhJEZUQLiALTHEHcMNeLfDJ+osaWr24QeLdIRT8Q/UhcXo/M5zjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b="uc+/RPZ7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.117
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021117.outbound.protection.outlook.com [52.101.100.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC203606A31F;
	Tue, 29 Dec 2026 13:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC203606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=uc+/RPZ7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D1qx84wqcm1h4Eok6iaTPZVKYJ5j3eQa84jvuBjS8bVcKPu9C+NDw/wAkkZq5Bw63OM4eB/BpUV1chA4nJRFprraz7rBCKjGRBEGHqCGhoWisIab5DBjc7yTA9bGX+Q0KZX1R1F1ov/BD8hUWWW3b/TXeFR7Nnd2/oNPShaTZH9icfVD1HH1F7xSVYmNgTp2qsVFDOvzhqzoMh84npcxFO7uR3+m1tSCeSLflC03rFJk8bZe62kE3jP/MN+4iUrxMIV9xqwrUK7ep8t72W7rx12lg555RgWBLNZxJtXWclNE2yHTuTjhbLbfzkpoIhu/Yz0f/I2DZzp4Qp+VroWlAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWZb5o+XONigzOSRULkgC40+KC/edjO742P77b10NQA=;
 b=QF1G2ato6BxZBkZF0mYb8nUqPcAz1vVxNLDcLyiKSZZ4UYCeulsk1rUdh/4Uecwvc6bg+8AyN0+dMckcs1vaHoBtf9MXfKGdj1lJo+aGdIpobJdvSvhNyP2Zr1kJKCnHFrVErq/pYNWlSGOij/D9jBz/OHwVPmRrYYQXFCzKWCitK7JJwBLI7YRr+0zAgg4jvpeMjdjV8OSWsF7Jr2sWkPwE0KmbER/4T9BrIg3tcmf+XwuB4jQGVfE3yprvasW3nTbgKffmotyg1t/MzYg9bRIyyGXjveLHj3WgEeDUaKURQBPNclM+YTIAV+EuEXl50/8509gK9FUy0rVJ+5ElKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cWZb5o+XONigzOSRULkgC40+KC/edjO742P77b10NQA=;
 b=uc+/RPZ7jLhtt4xMEhBYjyCQwatY8AvDkZ3NGoy5Lnk17UPM4VsQvBTvOPdcZDk/7cyF16DW1ZXQA5x+gVTX+SeP3Dc+T82HUKcMHDR6EbjbaRVozVUQW69Q9WOYj37FHjmS4bv642/medRiB2BsMgvpNyvqgnw2eT8YfnpZ4ew=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by LODP265MB829243.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4d1::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:00:52 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 13:00:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 13:00:51 +0000
Message-Id: <DNX8HZY2K4LA.1ZJXEISAFX92Y@garyguo.net>
Cc: <rcu@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Alan Stern"
 <stern@rowland.harvard.edu>, "Andrea Parri" <parri.andrea@gmail.com>, "Will
 Deacon" <will@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Boqun
 Feng" <boqun@kernel.org>, "Nicholas Piggin" <npiggin@gmail.com>, "David
 Howells" <dhowells@redhat.com>, "Jade Alglave" <j.alglave@ucl.ac.uk>, "Luc
 Maranget" <luc.maranget@inria.fr>, <lkmm@lists.linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Mark Rutland" <mark.rutland@arm.com>,
 <linux-arm-kernel@lists.infradead.org>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>,
 <linux-parisc@vger.kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 <linux-arch@vger.kernel.org>, <linux-doc@vger.kernel.org>, "Akira Yokosawa"
 <akiyks@gmail.com>, "Daniel Lustig" <dlustig@nvidia.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>
Subject: Re: [RFC PATCH 1/4] locking/barriers: Introduce
 smp_wmb__before_release()
From: "Gary Guo" <gary@garyguo.net>
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Paul E. McKenney"
 <paulmck@kernel.org>
X-Mailer: aerc 0.22.0
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
 <09e0c91e1698a864e9bd9dea5aef5439d0677077.1798403086.git.mathieu.desnoyers@efficios.com>
In-Reply-To: <09e0c91e1698a864e9bd9dea5aef5439d0677077.1798403086.git.mathieu.desnoyers@efficios.com>
X-ClientProxiedBy: LO4P123CA0265.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:194::18) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|LODP265MB829243:EE_
X-MS-Office365-Filtering-Correlation-Id: c0926342-b610-402d-af42-08df65abc4cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|10070799003|1800799024|261223233116899003|4143699003|56012099006|6133799003|3023799007|22082099003|18002099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|261009221227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UpkXAiEAXb1NLkAU10MsjziS879fC4xWMUEzVWUHLygzqqPj9lR1Ic+/WXvF/+wEtvwNSWWxlxXnW/Xy6P35bI9QCpg/NXNFNA2qsQBzPzxcjxgPhN0HeK2X+Qi6JbsQHCxA0F7/gsq1fCd/AimoNxLCe0mpFcyH683J544Bt8K1Je3jMw0funXpiVvur7cMgyS88O5gBpIqwmtACtalZ4sdhC8B2BsWPI9OWs9UHJAWt4EzgTqW917LeECWSFag8ifNfF+sSTzcyhWgBECDEsan0jW7TUkkJY3AC8guCx0COCu2VP7UT19/4wAeTnozMM2mVSIZQJpvxp15I9F5LDzc8iAyW/M8o/RqZ6oPeZCGstbphUUWnDn0Jy+n9Dlkj/UY+7NfD6eEJ4sXxg2ZSjl+9bux6+/LW9fdpRF2mVEDCvO7K91ud7ASPlTlGqYjqQKn6ycgJvGI0nbvCV3dwWuvO4c72wWZdGzWQax/RRLATP4xF50xVWMxiDb/c4W3ekH1hbDYdR7TVGrIY0tA1AQn8Kctf5TcwJYGeEylpy0guHxtRRnkKdeeqBx6pQZqToDpVbVK9TqX5l99TGubcmPuC0TM0iXyd7yint9nQCg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(10070799003)(1800799024)(261223233116899003)(4143699003)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(261009221227099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aGF6N05udnFoT1NEalEwN3FkbXhwT1dzL0dvSWtqcHk5VXg4NGxtZGkydE1O?=
 =?utf-8?B?dW0yUkhFQUppWS9aZEh5cUxPOTJGZ3RFTWRjTVIxd0V3dEFDQ1UwN1NTbzFT?=
 =?utf-8?B?RHZJMmN5SnpiVi9NckFmMm1SSC9BUXZiait5djI5SnpmSkMwblhKMElOL3Mx?=
 =?utf-8?B?My9vY25wcTJ3dVVZeEQvMWtxcnVRRXpkTlIzTk95YVZqVW1ZSVdrV01BemlG?=
 =?utf-8?B?TkgzMmtxYjR5SldyU3pqQWpzOXdxa0ZyS0wrRmhaclVGdVZJTDZycXFqaEY3?=
 =?utf-8?B?ZldiWmNlRFJhdTBxMjlicXI5SEErU0IyN1piR1dqN2tEYjRuaTZxTG9YQkNG?=
 =?utf-8?B?NmJIcVhZWS9KaDMvMVV4WUlmTThwL1ZuUFp4Si9QNFk5amlwUWUvZ0h3N2di?=
 =?utf-8?B?dE9iZ3BwVUZFMjl3dGY4eVBkbFFOQm5PWnRSOEJhN0dVTVQ1aWY0bUhQZlh5?=
 =?utf-8?B?SllJK3ZsSUVNQ2d2bHpYQi9KdmcyZzlla00yNnpkOWd1ZGJVUFZUSURielVV?=
 =?utf-8?B?Rm9wZlFoZTVZUDJJNjJwVU9kYW1YbDNUdDVidWFFSnBPbTlDUzdZUjk3Wks4?=
 =?utf-8?B?aWhRdjBVbWxsbHcrKzArWGpFbXhPc2ZnaExtUW9zRUk3bW1ERzk1WGQ4ekVl?=
 =?utf-8?B?bDBIaUhoZ20xT3p3elNNVTB6dWZ2S09yZWZOSmw4TWlKcnJwU2h3ZWwxMzUy?=
 =?utf-8?B?ZmJlNTQxaGdWQ2lNY09uL2dYdmZBMmRIcDE4eTlmN0FUZ1JoU0w5eDVIZHJm?=
 =?utf-8?B?Z1F6SklESzFYc01SSUd2N0RVL0ZEQ2tCTlVGL3Bta1BBL2liY0FsZXhtTkF0?=
 =?utf-8?B?TktMUmVYVlpCLzZQK1dSTFJtSWtoV1Izc2dRbU9tSlMwM1JwakpKdWtDYkxq?=
 =?utf-8?B?c3h3ak0rS1JEQ1dOaTZoWlQxelJHTHlWbjh0V2ljVUp3M3BMVC95bWxGMFpw?=
 =?utf-8?B?bnlNRzNtaEw0R2M2WCsrYTYxaXdqZGxZaEk2bEZLUHJua0VnZHUyS1pEQjM2?=
 =?utf-8?B?UEtpcXM2aGZGMko4VFg2aDhoSnhmdmU5UkM3M0Vhai9oVjRySVZya28yT0Ri?=
 =?utf-8?B?QjlqbXg1UDRLazQzMVNnMVVkaExDdi82TDVNOFE4OWZsOHlESHg3K21HY3N1?=
 =?utf-8?B?MDZxVmJDUmpyUEhLOXFIazBFMTlaVlJuNlh5d1hrME1zQlJHREpEUE5hQnBM?=
 =?utf-8?B?R0pHdDRxbDZxVTRkWHFYZnVqcVVzS282STFaSlBtNHFGQ1RBQytjLzN6dVVy?=
 =?utf-8?B?OGdaM2xTRlNqUS9UU0YrdXdZSjVDSzUyQ3RGRlVpVE5sMys4NEMrSldvWHpU?=
 =?utf-8?B?RHdmeWNoRlArYTdiTWgrcUhyakk3dTE2dnR6S0ltNTBBb1V5Z05naGNRZEZi?=
 =?utf-8?B?UkhVdWI5RllQeTIzTzdjYithOGJ4NkFTVXNxUHBzWnZEbk0wWUhmVjZjSk92?=
 =?utf-8?B?dlBoQXhTTnZKbG9IakdjckpxV25XZDlkcEpoaWtLSnNMNEVLNE1WeGQzblFl?=
 =?utf-8?B?TTZ0UHg2MzlxNitFcnl0VDdlcGZtazlxOHhDUkxESFBXZXRYZW5Jb1ZCSVVq?=
 =?utf-8?B?KzVoOENnUlRDUzd4eVFlNUxkTGpSdk9VN2RZNDVEd2F4RlYyV1BacEZSY3dl?=
 =?utf-8?B?dnFGN0VKQjF3K1R6YVFlNVZldUpRWjlvNXV0WTg3YUl2cFFVQ3JoWUdlSFJD?=
 =?utf-8?B?eGpvM0IvMlhnZDF2clVEdmQ3d3Rlb3Y4dEp0c1RFRVVEdVNGaWpNMSs3MnFm?=
 =?utf-8?B?ZC9JWldyYlRPejhyR1UzYXdlaHRCZ3NNSXllamxLMW9ZTzdvQTNRZkRGbXVo?=
 =?utf-8?B?YUdvb2daSmVySkdRZ3VyVEh0ekRtdE9QWDlVYWpScjJGQ1RRVEtKQTVGUlpE?=
 =?utf-8?B?blplM0lMSzVSMU5mWXBjK080TXdBR1dEa3JlRGpiQ1VpTUVWL1dUZ1dyWGhm?=
 =?utf-8?B?R1RjSkkwNDhpVnJnemoxS0krYVpUNldOUFRqZG9BQ29uN1JTdStqRll3VW5n?=
 =?utf-8?B?TFlYbUJsdlExZ3RoZjFaeHVidHVGS0U5NWRLNi9sQXM5N1BSMUlCRTZzQy9E?=
 =?utf-8?B?bHJpbUFTMHgrNW1DM3kzU3l2VzdOTjl1U1psUEFXaGd3TmZvbmd6eGNMdFJ1?=
 =?utf-8?B?VUdXYTJ0M1FFanloRGRJcWdXcy9NWDR1dWo0VHRKV3hPbmRXMy85VC85dFc5?=
 =?utf-8?B?cUhLQmErd1JXWFYrU2xCVlhvU2hFSndkaElzUUtWVTByR05EdjdoL09pTE9H?=
 =?utf-8?B?UTR3NHBvY1Bzb21pYUtpVWllRWg3VTQxNDJkbFNHYnVSRmVLVHAxK0Joa3J6?=
 =?utf-8?B?VHVGWGJvUVpTSDRtS083bE9YZW5kRTlUSHdtbWlLbVhELy85V0VVaCtXNDNa?=
 =?utf-8?Q?RVpEF1D5Clcj3Dyag2xLyKSD1rwWRyq7S3D+M715J/orZ?=
X-MS-Exchange-AntiSpam-MessageData-1: 54VIEx93D4Ez/g==
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: c0926342-b610-402d-af42-08df65abc4cd
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:00:52.7076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FOxVGuu92ts75BAH1b5N1gStCxTVZOqr8XQNov3ThRMfjhvjESr6T09Kz82pYViPfsxEnWWyXuxfGJ+mWok3dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LODP265MB829243

On Sun Dec 27, 2026 at 8:32 PM GMT, Mathieu Desnoyers wrote:
> A store-release orders the earlier accesses before itself. It does not
> order them before the stores which come later. This matters when an objec=
t
> is published with a store-release, and a later store of the same CPU
> publishes it again through another pointer:
>
>   obj->value =3D 42;
>   smp_store_release(&a->next, obj);
>   WRITE_ONCE(b->next, obj);
>
> A CPU which finds the object through b->next may not see its value. The
> updaters of the RCU lists and of the rbtree can do this.
>
> An smp_wmb() before the store-release gives this order. But it would be a
> second barrier on most architectures with weakly ordered stores, such as
> powerpc and riscv. Their store-release already has a barrier before its
> store, which also orders the later stores. x86, s390 and sparc keep store=
s
> in order.
>
> Only arm64 and parisc need more. Their store-release is a single store
> instruction, which does not order the later stores.

I previously noted that all architectures except arm64 and parisc can actua=
lly
be considered as implementing their store-release as a release barrier +
WRITE_ONCE (despite that we have no formal definition of release barriers i=
n
LKMM). See https://lore.kernel.org/lkmm/DHJ2YICMLZBL.1GJR8TQHG4A8C@garyguo.=
net/.

It looks like what you're trying to achieve here is to actually want the re=
lease
barrier + WRITE_ONCE semantics? (I did want to raise it formally instead of=
 just
a discussion in patch series, but didn't have time to do it yet)

>
> Add smp_wmb__before_release() for this. It is a write barrier on arm64 an=
d
> parisc, and is empty on the other architectures.
>
> On parisc, the store-release is an ordered store. A plain store is weakly
> ordered, because the kernel does not set PSW[O]. The PA-RISC 2.0 manual
> (appendix G) gives no order between an ordered store and a later weakly
> ordered store.
>
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org # v3.15+
> ---
>  Documentation/memory-barriers.txt | 24 ++++++++++++++++++++++
>  arch/arm64/include/asm/barrier.h  |  3 +++
>  arch/parisc/include/asm/barrier.h |  6 ++++++
>  include/asm-generic/barrier.h     | 33 +++++++++++++++++++++++++++++++
>  scripts/checkpatch.pl             |  1 +
>  5 files changed, 67 insertions(+)
>
> diff --git a/Documentation/memory-barriers.txt b/Documentation/memory-bar=
riers.txt
> index 61b7317bcf2eb..b87dd7793e1d6 100644
> --- a/Documentation/memory-barriers.txt
> +++ b/Documentation/memory-barriers.txt
> @@ -1884,6 +1884,30 @@ There are some more advanced barrier functions:
>       compiler barrier in a UP compilation.
> =20
> =20
> + (*) smp_wmb__before_release();
> +
> +     This is for use just before a store-release, such as smp_store_rele=
ase().
> +     A store-release orders the earlier accesses before itself, but it d=
oes not
> +     order them before the stores which come later.  With this barrier, =
the
> +     earlier stores are also ordered before all the stores which come af=
ter the
> +     store-release.
> +
> +     As an example, consider a piece of code that publishes an object, t=
hen
> +     publishes it again through another pointer:
> +
> +	obj->value =3D 42;
> +	smp_wmb__before_release();
> +	smp_store_release(&a->next, obj);
> +	WRITE_ONCE(b->next, obj);

For example, this code can be written as

    obj->value =3D 42;
    smp_release_mb();
    WRITE_ONCE(a->next, obj);
    WRITE_ONCE(b->next, obj);

and it's very clear that you want to order against both with the release ba=
rrier.

Best,
Gary

> +
> +     A CPU which finds the object through b->next, and follows this poin=
ter,
> +     sees obj->value =3D=3D 42.  Without the barrier, it may not.
> +
> +     This is an empty macro on the architectures whose store-release alr=
eady
> +     gives this order.  Always use it with a store-release: no order is
> +     guaranteed without one.
> +
> +
>   (*) smp_mb__before_atomic();
>   (*) smp_mb__after_atomic();
> =20

