Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059311;
	b=XNNPYp31sS3u2PvBrDl2og3BtGdpZTEHsPVCg50IrpSaxrduh/aqc2UToXI6fqdJDlrx
	 YDWGZyqSH935sZOvywx2Pm6tTqNEPdqPr6WP22w5jdzQOT359TDlAQznTQRNrwpRZDmIs
	 TMzahXCyzBeNBfsjNPQu6XI8oK6aEsLRH41ojHa2xDd3vOsmxSAIkaDQvgVAYlDzZJRE3
	 SL70apym69N5MUlskgfYiNDPmstu8f11n+aRnhHT9hFSfx3cdpBxsehNeM4wILpV8WpDR
	 MnFDmFBK05Yu44OppXZ6Ta1bit8etOgjfcqTKM/BBYTB6ZM44Ov4TTV/bxDklgbI83A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059311;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=qh+UfxacBXKnU/vAixgshNqpMtXYj1aHH+nFhx3hxXg=;
	b=2XxXkDnXeVg43FYDryLZel8DsBCVqR7kS+77Xoq5rUtsugAh2Qa7K4UNj/V96RkM125K
	 eTrr1avmuF/yRgW+1fYOnE2YdDFnAjhB7XfyNf0C0wi/XLSGdbtE6q1yw8N8d1Zmcoc9b
	 0jNzevsvQEFlWBSfTtRr+2g87DaoC/IDCkcC6ugKJX5/qtjyx/cSzrRzGmjLuVqmHLZuf
	 sPTksmq+S6VfESiq8q0EvPCiA+JOE0CDitl5eUJZl0VPZTchYZ3ujKCj2eEIRZfKz8kqs
	 l//tN7BH3YIMnH3vF5vpKQWR3vdmUqi7IUqR9ediYU2juCOV7KnCs02CbviiwwqFiWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PjVjy0mC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013066.outbound.protection.outlook.com [40.107.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85707606A681;
	Mon, 30 Nov 2026 17:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85707606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PjVjy0mC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jwhjBIvS1z8Djd5DP1lEtwso/Lp1FOzXn4hedlnqJkG47ZGSSaISXPS77jVb/TDgGEge7jXY9ipB7zbh///pOsa7ayvQnVLiGwoe/4iI85a2+Lvn7A/DjIDYjrscCVRo3zcwGOGYDROgR96+B3/heU0vD5gXLpdSs4xcpx4ep7Pt/uw2+cKir66AVrW/IiIg/atiDhmdhUEc+xB4UfyNCWmDZaESMQziDpXSgDSjzpOijxU6oVncoCzbiwmlijgBkZuT4Vden/XwscK01+EvZpDs3dUWCYjcbQ+YfV14RnE3tfevTTrwUWYmgCxkeRvf/RvanOR+tAGDUvcQMzhuRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qh+UfxacBXKnU/vAixgshNqpMtXYj1aHH+nFhx3hxXg=;
 b=jWbcArMFvPlk3GeOPbyDr9QyXWc/DwMCPqOvPHrc6N/10r6N7KuC7GYeuy1wnvEHXQ+mVm2xxRJxZreKb+uS50vpKBw1HKtasf78UTBPXvLftGbF3XDI6I9zbiNj7A5yJSqhuEQa5A3IO0xpmTtW7sJJrHCgTvC+vY0xDDKBbmBp9L9y0Boo3OnFrTA593sMLwzPsxkfJNGrlTPxJb9/Rle8q22q+x1YIJyl1dIxXu1wTiZfS0drwW8mncHQnceUqnUJR/DYBEEpZhSTlH7DAbcwFjbIu+sFLBItLsBpoDPFtdwwjyvhBcrYjo9xEb3fwEywzXvhUtQBeAq3sL0aZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qh+UfxacBXKnU/vAixgshNqpMtXYj1aHH+nFhx3hxXg=;
 b=PjVjy0mCo3JVyC7ql33sYtn1HD8i8/t29i9NmV1i/h+PNiwvs2ZLqrkOZ8furJ6dqJZNMMXlP1y4YXYnOEWV3820cRianrz7upR0dlsuEcl7mYmKJKcknMd/cAYCLLSHxktwbYHKSEfXKAqmcanR41xxaczOaLoWizLbn8xXrUjoatEWQzfgDwMZzvpkA1ZqLMawdIGJKiWfWDJVC9CGsfDt2q18E8NrEYgI5bgmAtDdU02+U6fws1HbM1feq8mlLJlNFiElXwS327WMjrSCsCrCetD+5kpgFNb0tBJFphBA71OAVPXRGQ7mcrAvzXts5PouEX6ymZURiMWNyu4YbQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV0PR12MB008041.namprd12.prod.outlook.com
 (2603:10b6:408:3f0::14) by PH7PR12MB5806.namprd12.prod.outlook.com
 (2603:10b6:510:1d2::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:21:42 +0000
Received: from LV0PR12MB008041.namprd12.prod.outlook.com
 ([fe80::b914:d7e5:4df9:89cb]) by LV0PR12MB008041.namprd12.prod.outlook.com
 ([fe80::b914:d7e5:4df9:89cb%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:21:42 +0000
Message-ID: <8c89b039-e8ed-4b7b-8cfa-8a4d330b28a5@nvidia.com>
Date: Mon, 30 Nov 2026 12:21:39 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] rcu: Mark rcu_read_unlock_special() notrace
To: paulmck@kernel.org, Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Sechang Lim <rhkrqnwk98@gmail.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <jfern@kernel.org>, Josh Triplett <josh@joshtriplett.org>,
 Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 Puranjay Mohan <puranjay@kernel.org>,
 Bradley Morgan <bradley.morgan@linux.dev>, rcu@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
 <DN710OLH9HHX.1ZTIKOGZ6L7LG@gmail.com>
 <e972958d-0c90-4449-8c77-abd1820cdbcb@paulmck-laptop>
Content-Language: en-US
From: Joel Fernandes <joelagnelf@nvidia.com>
In-Reply-To: <e972958d-0c90-4449-8c77-abd1820cdbcb@paulmck-laptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT3PR01CA0128.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::6) To LV0PR12MB008041.namprd12.prod.outlook.com
 (2603:10b6:408:3f0::14)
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
X-MS-TrafficTypeDiagnostic: LV0PR12MB008041:EE_|PH7PR12MB5806:EE_
X-MS-Office365-Filtering-Correlation-Id: 910c98b7-099f-4237-1817-08df4f0666b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261009223027099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	zoE3y5ViIDADL/BJ/wZWfeDYkqAo5pMmpvfAGIjv5jkBg/zLzstoF+z/fd2jBcTnId5HBypmWIPmWRL/XPPCGsy6673TLz3HsetI8yyYwZ3Wqull5EgmJHFfpKkj2tONQCMdvEEoGE9IH2zEmo9EMkSGMHQ2V26oFoTVHyFsMHKSh/jfhH81Ge1/8/UykzclyF7MEKGlyM+kwApVr1ELyU7vOATmI7WOPBwAtyOVvKXp6dWj6zdimryZL+Ee4yYK9O2IrEAL16OYp5fV76LI/uxpBgrd5QfBvMDVDjvZf79lDhOLNEcoLEhzvIWvZUgU/wPxhOJyOrrZPWiukSU1DlrMJtvsb7ScdJp6MPlsZ85iffnCFGluZq0Id+ijNOP+q9bHNniPL0DEVQJMrCq1a4PrRU/Fweb42GApMNU6bxWdo0tbxdlC8W07QcSZFEHL7PDNIjgUP3HibCuQ0RRx1kR/VUBmdMClJVlpYHv80BbHOQXDaXclOmEaSeArlt2Zqf1EvjNjUq6rkwlKkWX2TTY5ySgDOdFF6eMVlgzCgXnWEZ9lN65ipfuvkc3ZqtXt0F9ATAYSlM3zSuKQ3dOnRfqYs/NxSgPC+nsT5OGIf9GvSILuTkn5K8sLDOxTpfjKrU7+4NgUCe67yaxdOX41uN2exbO2GVD/HtC/JFngqws=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV0PR12MB008041.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1BHakIzNnFUay9QV016U0F4S3VHcjhxeHNTbWY1a0RNLzFOZ2d3OHhBVjh5?=
 =?utf-8?B?aWdsQ3YrMExLKy9qci9NYlpyQ3R2Ti84cy9peTZpeWEybmVHaWZ1TDBZMk9j?=
 =?utf-8?B?SkRYdlBBdGxpaHd1dDlFTjYyNndkcFZOYkNVUGlLcldUZTdaOUtSMFVqQVhk?=
 =?utf-8?B?cjRJWG9ycFUyL1VlSUFBSDNJVlF2SkRIdWVkdkM4VEtZMnc3Y3pZM3RHNXJY?=
 =?utf-8?B?ME4zRVZXVVVMcHFiUDNERDN2WkVNazViSUhCbUZGekhhd1RwVTdVZ2NyNE9q?=
 =?utf-8?B?Qm9MdHUzWWVhUkU3WlRiM2J3Z3F5SGtqMlV6L0IzQ1dHV0ZtZHpsTURPRVUv?=
 =?utf-8?B?S2oxM1BRVGhoa1pnUE5XUnpZeGxYRUJENklRZU1jNzBNUjUvaVRWOXFHT1Fp?=
 =?utf-8?B?YnpPZWFjdjg0MFJ1cWM5US91aEtuUytodTlEMW14eGJicmY5TU1NZUVhcFgv?=
 =?utf-8?B?eG5mZmFtdmprbC9HR0wxVW0zZ1BZWTkvSzlUUXNhZW40dWdtNU9vNmd3MkZB?=
 =?utf-8?B?NmFqT1lKbTJoeXUrdVIxUzNYMHlicVpvNExwRE0zVFlsVW5WWEJ4NDdNVUti?=
 =?utf-8?B?Y1RzQ3RET1V5S2VCTXp6VlpnVWFnWGJYaWFBRE1sN3lFcTZPUkJpbCtwSDRZ?=
 =?utf-8?B?K1BvT205VHBhUFBXS21SNzdaRW5KMEhrcU12QUJvbnU3YnFBV2FVa25hU3BR?=
 =?utf-8?B?Ui9aeUVvektLdVF0dHZQaDlyNFEyelV3UGQ1Vndma2s3b0lKVndPM2pLd25r?=
 =?utf-8?B?M05FRXpsMEVObzBvSVVCTWlYdjEwRCtGeGdYZ3dLUlFaYjhsTFBEbFBMVE9C?=
 =?utf-8?B?SHFLeXdRVHhkNHN2V1hsT3k2M2RaNkFMYXJGSXdvTkZRN1o4cW5VZzEybG1m?=
 =?utf-8?B?WGphSzV3T1ZoQklVZVpPOWJhYU52aDVaOUFtV2NIVlVCRlVGK0RWdWh4M1VK?=
 =?utf-8?B?M3ozV1lEYVI4QmROVkkxUGpTd2Z3ellrazFpQ3YzYXlZN3gzYlVaY3o3eWIv?=
 =?utf-8?B?M0g2MHJoaFpLNnpWZnczS1I3eklnQXZWcmpyditUelNoUXZkNFZHRm5ndVhI?=
 =?utf-8?B?V01aWEdlREF0SnE2dUZPZnB1YjlrY1BMUFFWUVRLV3NDdmZObWw2RXBERWZu?=
 =?utf-8?B?YzNRWUhBYUZnS1d3N0xqNlhqUk9za3hRZm9Wa1Z3L0JIZXp1QVJ3SGJZWnBG?=
 =?utf-8?B?c3lzR05UNXFHTHhSbm9QL1J2T2Iyc3FhREdGVlRPQWZSd0VpRUUxZXVQQ1dM?=
 =?utf-8?B?a3FEU2ttNHlzSDh6S2NoS2hmcVZpcCt6cjhXdVRvcC94U08yWHJuU3ZISUdu?=
 =?utf-8?B?OGVMUGd4TEtRTWp1UW5TNHk1UFNzWG9MbzhnSVFjVnNrWVBET28zTVJIZGtW?=
 =?utf-8?B?V2JiMzFRYk83U0VSVVp6YmNqU2M5NElxN0pIdDZxbVRjNXJYQXJlTklmbGtv?=
 =?utf-8?B?bnR1Tkl4NlVacU1KQjJIOUh5L2x3Z3NFY05WWldJU2NlTTdxSkR5U2wwWnda?=
 =?utf-8?B?cU9Rc1hhZ2ZPUjY4WHBRalhuaHJaVFlaOTlEenMrZjVFaEFMMURpdnBLQzA2?=
 =?utf-8?B?UTI5UE5jWmdqelVNNDNnc0ZxNU52T29tdUZTSHdkeXFOeVNHcWRmZU5qKzlS?=
 =?utf-8?B?QnJnc0dVNERVS1A4aXhZT3JzTkJTaFpqSWRXelpXVnl2c0hDTmgwR0V5ZStF?=
 =?utf-8?B?NTRoc2cray9EaGhJaTFybHB1NDBGcTdseEVsYk5QVENZckVPU0lyejBnR3Vt?=
 =?utf-8?B?eFZoTEpGajI1TlVwVTdZdVFTV2JvcnJNazV4Z2dJSDVtbE5tWEsvdE9WckZ1?=
 =?utf-8?B?VWYrSEpQaEpoSDY0NHQ2VUQzWmNEVFF5WHZBTlUveWpwMThnTGxHMzV4QmZT?=
 =?utf-8?B?alZIcWpDcWM5SlJiaG91ZmJlS1l3MWZrVWVrU3VEdXdIUTE2YTMzNGhoTnJ6?=
 =?utf-8?B?SmtKQnB2c1ZHNGNabmdOQlI4d1cwMElpM3Z4THAxZEgrbkEzK3JKcUhtUXdT?=
 =?utf-8?B?S0tuTTgyZnovRGRyWTFPVEV6ckpQaEpmQTRLa3NValhnYWhITnNXenh5djYr?=
 =?utf-8?B?UFdPOThBRm1va0pSNkhURzloMmU4ZU5jR2dMSVdKK1BnQ1FjQ210RlR4R3pK?=
 =?utf-8?B?Z1c4VStMQnFGZnNuK1k5WnZIdytKVFcvT1NjVjJrajJyRkhJWEM1eCtVaXVW?=
 =?utf-8?B?WWtWd3kzZUdtNDdNUjNqL1l2YlU4SzFmOEhBNy8yYVFPYTNobFZTUEw5WFNK?=
 =?utf-8?B?WG1WLzFvczN0RUF1ei9KSkRKQmZkQnFtVlE5MzVQb1ptd0dranZvRENKaCtE?=
 =?utf-8?B?dWFqRGZZYUdVTnZsVUFsT3VleVFUUi9NV01HYXFOdk14OWhRVlR2Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 910c98b7-099f-4237-1817-08df4f0666b2
X-MS-Exchange-CrossTenant-AuthSource: LV0PR12MB008041.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:21:42.1822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lhzYPKIL8nz5MVObIQV3NZhniS7zL+PUdUaKYy2rc2fEzDPzKSn/KwybvHrDsFndna/RyN0+gSYmhTRPE6CjWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5806



On 11/30/2026 12:18 PM, Paul E. McKenney wrote:
> On Sat, Nov 28, 2026 at 05:39:48PM +0000, Alexei Starovoitov wrote:
>> On Fri, Nov 27, 2026 at 10:19 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
>>> Mark rcu_read_unlock_special() notrace. rcu_unlock_needs_exp_handling()
>>> also runs with .s set, so mark it notrace too.
>>
>> Paul, Joel,
>> pls take it via rcu tree.
>>
>> Acked-by: Alexei Starovoitov <ast@kernel.org>
> 
> I am getting a bit worried about the increasing fraction of RCU functions
> that cannot be traced, but:
> 
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> 
> Joel, are you comfortable taking this one, or would you prefer deferring
> it to the following merge window?
With the above tags, I am comfortable with it for 7.5 so I'll apply it, thanks!

I am planning to push (other recent patches, not this one) to rcu/dev branch in
RCU tree, but this one can go in my almost frozen 7.5 tree :)

thanks,

Joel Fernandes

