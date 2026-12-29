Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558704;
	b=1cvan8uBz0MRMSs9QcWrzmAdlI8mQs97My22MzJuMzYyRLijJYbXe8FjCtGjxFm/ZoV/
	 CrIrb29tQhNoC0zkCDvzRroDsTSAM/cC/yKh5KzlQopsTtEsIMsNoPP9w/Fv9PMW4HDnU
	 rxbb08AqVcNTSScmE28jxjfhkrUU8dJdDhHOzKY/D+BGs8DYRDXcDCTKAbUPEPGnsHF6W
	 59u8vNyzWgHr6Z6JERqljOTsO0JiapDPf0ucSyP9uGQoxuJ7J8OyRLIbWlgPFOXuOlqsb
	 Sify/lm66To2hS8sW9eY60C0+3IPJKA1FzQTWeN2yUcRw7/6dUiwJEL/obC0mBTOaVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558704;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9s4C5hrp/b1MdfWD8Di5J1Z1UHZvnj+9I/wfljh9Izc=;
	b=bmlaE0JxGPh7GG8oToNuCKFTmIolo34YRGN/JiwUq2gRU10+3hogoPzk0bnamkL25Rqc
	 8Q/VFfSNUsvRAWdb89/LisJtqYPqaksPbEaaQzJ9DQ/RjCiw1ZnbWw2LqGB5xD1dpKbBf
	 Jto4h4d/NFBXUQgZvWKxLPWU3dI6sgWKwGb+XezYTmrDUMkRYRzpANvkIhyYxQOrtnOqT
	 fuwvkk49uIsoD2Kd1XCVzxb7jW4tKNHlCA3M+hKerzOIhhEVGM1xWW2sE9uiPZ3HcyaVP
	 gu6PfynmMMoiEu0Q4VyIzyitFS5Is/3oKjpucqSXROBxKM7qyoEPsodQsnUtHCkzlOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=DRvxt8IL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.75
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021075.outbound.protection.outlook.com [40.107.192.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55713606A31F;
	Tue, 29 Dec 2026 15:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=DRvxt8IL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WFALlUnbmSNt9Ey2vlELMJMEh1oa1abfoG4sS8oY2epwG+W9MoSJgEVkUEI6RndCVZfoc4kjkwevbS7LdGIFfgZvLm5xv5FLwyVb3rRm4xIzJoFegJYQ7emu2YN3VXAp5sYvomLXzq09y7k0h71n+UhASJ+mymgTTYKZLEVsYjuJo+KkJgvBxxHDfiVQYwFS7dKUHQyV1CGhSqrpKcC2RMTO4OQe+u4WBgsRNI2AbfhFy4AKMuhietZTRyDDmGaT5rzqzYhPyzEsrupVth52WaY7MuLYe3Fne0oXuxiDW3FtMtK84/fWM1+XzHqgMOaxpnbN8Lw/PLB595U1HOWTOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9s4C5hrp/b1MdfWD8Di5J1Z1UHZvnj+9I/wfljh9Izc=;
 b=RcET/pyB3aPLCc6EpfnqAAxysbglgK6g7aOqm/okSvX9BAV5QoEy4PkKtAFm9t2oJyxAxGXsBV9jef+f+Lvj34kMlSlQeFLh4rVUB/iCyUSJZQtv9Cgdj08YKun4K4fQCL68n2bFZyBq97GcZrF0C1sgM0CjUV2um54AG6pza8h5rXwUHP7wTlE8OXzT7GJ2m74SK8IEM50ZGRk+kQ/zbAB1t7kHzP9lVwkMLvsDhwnLvdFOibSMc1moyG9bdzI0q0IhdSdFxsb666HAl1myCMRSa17pTz7YodWdNjk7F8mEqX5nwfSO125S9EVsXV5RRd6TEqpUKhbVukWGRtNecQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9s4C5hrp/b1MdfWD8Di5J1Z1UHZvnj+9I/wfljh9Izc=;
 b=DRvxt8ILdz0F3bZA9GhvJaO/08dRCKJEj940osxJKx+ZiptjqpmFDdmgevojay+myRV7NW2lKQGUZsudhqtstkEb/YEzdCIfuIhRjYEj//724QM4VxuTdhdS8KPDWzPDIkZa+rEA/qk2Cg/My0+okxbsoFPUi0vCHg2jJANQHpnkvlxQ4648uV6TStelity89G40S063ey4nNTy0G3Glyo8ri9rYEj1yClyDY3RyVkME8qvuCNfNZw9dx+hFCEKRU3gYhkZPAOWmeNutdW0p42OdNk4Jdkc1voyBJGVegjmGHIc+4iPLTENj0pNC52NTo+o6IVR6dAOiNLE42hGKEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQXPR01MB6381.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:4c::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 15:38:20 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 15:38:20 +0000
Message-ID: <4eb0c07c-2c1b-4ee6-b91f-5c34940469c6@efficios.com>
Date: Tue, 29 Dec 2026 10:38:18 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/4] locking/barriers: Introduce
 smp_wmb__before_release()
To: Gary Guo <gary@garyguo.net>, "Paul E. McKenney" <paulmck@kernel.org>
Cc: rcu@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alan Stern <stern@rowland.harvard.edu>, Andrea Parri
 <parri.andrea@gmail.com>, Will Deacon <will@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>,
 Nicholas Piggin <npiggin@gmail.com>, David Howells <dhowells@redhat.com>,
 Jade Alglave <j.alglave@ucl.ac.uk>, Luc Maranget <luc.maranget@inria.fr>,
 lkmm@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>,
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org,
 linux-doc@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>,
 Daniel Lustig <dlustig@nvidia.com>, Joel Fernandes <joelagnelf@nvidia.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
 <09e0c91e1698a864e9bd9dea5aef5439d0677077.1798403086.git.mathieu.desnoyers@efficios.com>
 <DNX8HZY2K4LA.1ZJXEISAFX92Y@garyguo.net>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <DNX8HZY2K4LA.1ZJXEISAFX92Y@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0118.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:83::6) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQXPR01MB6381:EE_
X-MS-Office365-Filtering-Correlation-Id: f64eb768-da7a-43fd-df2f-08df65c1c3ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|7416014|376014|1800799024|56012099006|4143699003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sZ9xfIfCgWwfy3Bek8vzok+B+I41hZspmTBeYlnesxIdBSOlXZYsqFZXNdZRggLtBuKALK+f/LwC/ORYpETUA2sNhvWMK494mtLzbw2L3BZDJCFisjlKa1Hdi7l9HZYqodfRiavOSyCBFrJ19SJAj8HUVIYO2Z0gwNQrVKVttBSGTdLPAIDN/fhwEoiJOSVOfJd/cZiONTW+O3AUPcr1r1f3sybC1ls4AqVjPurgHZqm+BIKa05VjuolXdhERCJ1a2w742iXm4Eynn23okzTmzR4PnGSwShQf5kiP/3UcSDureoCf+zvcxTruxkjKiSC7pBR2MMUn1LfNvStA7F8QdkLpwyR+l+epQRclEjYZvjr6yJelAtsvZMIEbCFuHYvSWtf5utar/ymum1I1cxUZfWGlGBgSPgbhj0ntHuvw92b59sC37xef1DCl8KwJr9xDh9DAMAqxdNQLRucJXEX3P8JEGUakn4bBhVYknL/tCXJox4tSwuYpr43llXDWERSPI6H4PsYMAwLcyTEiPkMaZo7QaUHAgkFL8Wx91NK5DK0stVn869QiCfXmhB6cayNOq37i4NNkswMpYeMF2MeNKhORMmhjjPkGZ6LmIOH8ho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(7416014)(376014)(1800799024)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RU1ZZFhxSXdVS0tLcjNzM0N4NHZDVDRodUlQUUloK1IyU2VUVVB3c1NuZFhl?=
 =?utf-8?B?TmJ2L05XQjd5L1ZYUzhXVXM4T0ZNQkt3aTRpYk92L1I4SFZNM2x1MUJrZWFI?=
 =?utf-8?B?YTVxV3EvNnB1UGpHbTVxUFRWcWNJOGJSR1lXb0tTa2dVN3JwbFU4VEZ2dDBa?=
 =?utf-8?B?L29ocHFyc09HM1p6c0U3V1FGdnhaM0xPaG1MU0VueUREYTlEQnZQK2JsUTRw?=
 =?utf-8?B?cm1WUVpMQmlYWDNjQXB6VkpsMGs2OEZYWTVDUXgrTEZVZlhZdjBuaE1QV1F4?=
 =?utf-8?B?SnhEdE9zY1I1dzRmakduYzROc1lzZXdaemgwRnRGYmc0WWNZeldzS0lqaWox?=
 =?utf-8?B?T0JKUGM5SnR1ZXg3R2w2RlV6R25oeUhNQlNUY0x5c1d3cHdNK0tnV1JHMVJp?=
 =?utf-8?B?SExYd3d3bGhUaS9ZcWIyajRCcXhXYTdjR1ZCb05lb2hpeDkydHpYZmpaektC?=
 =?utf-8?B?K2k5NW4ybStCc1ZicFlNZjZnUVJtaDFVL3BKQzVCUC9YRmJMTy9GclNPYzhH?=
 =?utf-8?B?dTl6ZU8zdkRUWWNHWjhSWEdjYVdBdG1FTElPdGVvNSsremhrVnVjVTlLUjdB?=
 =?utf-8?B?MUtVSjhDOFE2WCtrbkd2b2N5Sy9jWkRNVnNoeHhobVpkdlNqYkpCaG5qNFp2?=
 =?utf-8?B?U0hPdXd2a0d3WHVrbjVQVmlKZDBqY29JMmZQaGxSUHpYcjJoMjVyV0pxanNY?=
 =?utf-8?B?T0g5QVRvOUFDM0pHQWVmUlBLT1cwNHgyWGpIZ1hldkxVckwwTHJraitjbzlH?=
 =?utf-8?B?MmE0MXBMdENhNlZWT1FhUStoWmkzQkp1Vm4vU2pMenRKVUI5dHpGQmZMdzVv?=
 =?utf-8?B?MzFQaVlJZkxITS9WaDVTZ3RlbVZoZkRGTFZTUVRhVzl0N3NjamxLdEp6OU9x?=
 =?utf-8?B?bmFIcVgyK0l3dkR5K0U2M2xRZkpSbWZpSFFjTExKZWNIRjRGekMrOHphUmRp?=
 =?utf-8?B?MWhPODZmSHQrdWxhcTc1NzlvbHNvUG5DQU1XZkVUYXkraVQ5TEV1azBTc3lu?=
 =?utf-8?B?d1B1M0RYaElOQkJOSnFnaHV6Ym9pS201OVIzMlR6YnB3RGRpYzJpamhHdkNz?=
 =?utf-8?B?YWtXd0RIQlF3eFM3c3lHd0hnVjNKcnY5UC8wNjZuRU80QWsyaXpOY1BrNUN2?=
 =?utf-8?B?K0s0MVdGQ3ZoNk8zNVkzVVk0WlRsVkI0bWpKNmJiOUVuMDRKSDVMN3ovUnF3?=
 =?utf-8?B?SzVodHBGMWpiMHB2c2wxV2VnTWo0NTJYS1ZCV1BmRXRkT3hSR0hmaloyZm5U?=
 =?utf-8?B?TkhoUU5kZi9FM3dHbTM0N0hTaXF0cDRwMmJjL05uWklWeHJZQXBMNkZJYkZH?=
 =?utf-8?B?OTVsTFFmOGJnc3U1TEZaOUxmTmthOFFmSUp6TzIrSVR2dlRkZnFsem8wajdF?=
 =?utf-8?B?WGVUREVuYWkrVEMyZ0F4N0UrTmpJeUFJK2h5U0tJNjF4Tms2Ny83SDJUeXMr?=
 =?utf-8?B?a2JYL29aWDJIQVQ1cHlZWlNRSGpQb0NXbVl0clpNSXBCUzB6NUZxTUxwcjVO?=
 =?utf-8?B?WnFoeDVkbENyN1NxUFA1MDlRZldLTmJNVTNGQjZNZE9jSVNyT0llOGhvQXZj?=
 =?utf-8?B?U3RFQjlTZy9NWFFRWmRUaEtuQ21vb1ZjY3VyMDRNSGdDbXdwQzJLZE41ak9R?=
 =?utf-8?B?LzI1bnJGZWRMbTBjaXlxYjZsR0ZTNk9rMXFwOE1XOHhVUE1QaTJ5YkVEdmUy?=
 =?utf-8?B?bXFsdDduNDlSRDhoNnpFRnR6Y3h6ckJvUVU1MGV5TVpkNVAxYUlmemVvbEhj?=
 =?utf-8?B?R0dvbUdwb1BsQ2E4WElyZzQ5R3l4aGM4TWNkaG1JL2FuU0tjQnZkNE5PZmhx?=
 =?utf-8?B?eDhYcCt6U2g4bUdrc3Q5eW9DdjEweGh6cDAxODFOZ094RmV5VmkvRW0wQUFC?=
 =?utf-8?B?SXZ3NEdmQUE2ZmFObTZIVDY3b3pMbzlaaCtUTDJiNFcvSy8rdzJzeDVXcG5j?=
 =?utf-8?B?YXhNRnRVZ2FFSmdYa2pESmlYd1pFbUdsclBaSDAzeVRLblNtMkM5MTBQT3Jq?=
 =?utf-8?B?VDEvaldkV1JlQUFrZEhadzVNeC9IN25sWno0dmhlenFwY3l4dzlvUEloa29X?=
 =?utf-8?B?cG1rSFo5dGNWMThmWDlNeFVySUhOK0VGak1lTTd5Y1JWeVhCdkg5QlBlTVZE?=
 =?utf-8?B?N2R2cENiNjhqSHduSmt6Z0gwRzVhRVpqeHR6VFEwak5ZRU4yRkFhSjA3MDdq?=
 =?utf-8?B?Zm9HWkwzWkRIZTQ1UWdHeDlmbS9sSGxFbjNOVjh4YVlidWUrWTI2cHN5WVpq?=
 =?utf-8?B?K3ZYM2lnN3JkUE5jK282L3p3eVlia0Uza2JNcm93YkI5MWhkNWtrR2FPdnJz?=
 =?utf-8?B?RitwODk5Lzg3NE56UkgwNy9JWkJQNUQydzRFNVhHekZWaEI4c0NlRFRWeEQr?=
 =?utf-8?Q?MprKdA/rXgHUjNrE=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f64eb768-da7a-43fd-df2f-08df65c1c3ca
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 15:38:19.8913
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hZaESfOB7msMRfqC+vnE0sEoc5xtdmERmbDyPhp/Jhke5Y+I3KKIJyzdFjaCsnPTaaVer7DHLRLR3jB4Wifcc7d0ln7Z+DwsKgnc69m8EvA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQXPR01MB6381

On 2026-12-29, Gary Guo wrote:
> It looks like what you're trying to achieve here is to actually want the release
> barrier + WRITE_ONCE semantics?
[...]
>     obj->value = 42;
>     smp_release_mb();
>     WRITE_ONCE(a->next, obj);
>     WRITE_ONCE(b->next, obj);

That would fix it, and your example is easier to read than mine. But it
also orders the earlier loads, which this series does not need. So I see
two separate problems.

1. This series: earlier stores -> later stores

A write barrier before the store-release is enough. On arm64, this is
"dmb ishst" before the STLR. The next version uses a plain smp_wmb() in
rcu_assign_pointer() for this, and drops smp_wmb__before_release(). This
adds a second barrier on architectures such as arm, powerpc and riscv. My
follow-up to Alan [1] has the reasons.

2. Your release barrier: earlier loads and stores -> later stores

I would tie this order to a store, with something like
smp_store_release_mb(). It would replace the barrier and the first store
of your example:

    obj->value = 42;
    smp_store_release_mb(&a->next, obj);
    WRITE_ONCE(b->next, obj);

The reason is arm64. A barrier alone needs "dmb ish", which is a full
barrier, or both "dmb ishld" and "dmb ishst". With the store, one
"dmb ishst" after the STLR is enough. I checked this with the arm64 model
of herd7. I did not measure the cost.

On parisc, it would be the ordered store followed by "sync". On the other
architectures, smp_store_release() already gives this order, as you noted.

It would not promise an order between its own store and the later stores.
On powerpc and riscv, the barrier is before that store. The name is open:
smp_store_mb() has a full barrier after its store, and this one does not.

Would this work for your users, or do some of them need a barrier without a
store, for example for DMA?

Thanks,

Mathieu

[1] https://lore.kernel.org/lkml/cbe6dcf6-a9d5-4a4e-bc0c-bec7520a4d17@efficios.com/

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
