Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082131;
	b=mmOISBKS7wbIBot4A/mztzor79YZg400Jyi5bmSWq7ZjVNTKlbZYF9L1SEjAaC3rrhbj
	 Uss4JrETv+4wg1OQ6GRmL73UB0okqVVnYc2cBoRosJ20zGw/BE4sQy+B1RLzO2YAhQF3y
	 IDLLkFt5yasw1rbOitOWdcy8hU241zOWn8C5G6UQKb0atOcAJg2FHvMWLZJ7+/1tpN9mK
	 y1vqaEGF+r606ALbCsjt2FY9CQ6k73uam5zigaOi9fEiNdLY1aWlDNUPJAON3zmbvKpEh
	 3s75WTIGYwZApKGYeKizJdEXPiHfM9BREeg5d+Uu0GLrFRHJ+3FT/OvS356YkCJ1T5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082131;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ksMTYUNQXx6geEiCpKFQZsB0cPF9qWCTve93zZtSTdk=;
	b=2AOOkmIJhIDpsusEeID125enu1ciVWIyKJ552ixCYCOApUKty14r98/VQmT72SCpms+4
	 5JVqdFTCmYmplBCKvTseJWAHpStPefZHSVQCsX9FTIeBqrgRaQ/1FaEeFzw5lz2QiwdE2
	 CRZNn38zCy+kiIvazrYGU+Ry3uWZP7jeJONNc1biws1JloVzoeXBUyiLHv9RvlOwr9Swk
	 hF7F03jtKAC6MFZcOLMhIrTGs4US+BnkMvkcaLu1yx9mxiQgLC6vCT+EWjA53i1DWb5/B
	 HhfA3t5ZlYvdJpyoXbgv3NMR4OGHuWHkX/9gSmOfn3prBsZmujGcma4561wAZQVucHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H2DQfGDp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.4
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012004.outbound.protection.outlook.com [52.101.66.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC9F606A33A;
	Thu, 24 Dec 2026 03:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC9F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H2DQfGDp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q7ttIwlBPVhdOQU8Eexb3csWTQ24GJMV7zEoZIUvhIfahulpMBB59On9KX8iDI6TJoOjxu2Da4xbBfo0KrMohQrTx31Cct02ej8RcJ1vPouhyIjB/UqcolRftp1hHjEUD0dkyJYIELbCGgmvYD0Res9jkchUUJHMKwn50noOlvhpCVQVZCVMDWaUtTjNFqxd6BhaHmHYGFupO+GzStgWQOWPgDMxJLP/KRMRGlu8uAlMdQ6DY2OoxcsDmw98n2xbkhh3IH9GVltpZdZzMybCKXAxC3JI2voxIE5cgC2MuJFp0UUH2sfYLXh2v3QbAfJMHEaPU3iNbw2hsW2e40YVbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ksMTYUNQXx6geEiCpKFQZsB0cPF9qWCTve93zZtSTdk=;
 b=Mjt86YPyZvVxubs+uvvFpcPkwFbIzkYW0e2iXT38UAIKJ4cgG6hif+pZrHR7w7kfQGShfYbm50T8YRiPVS1xnaLqfaaIUkncwcPoL67a7lwI1OFvbMH4YsclBHVD0F/XB85QWwlhEfR0Is6EINO+SnCrdedV0GIQyNkjK2FQO5KHW3AcWv632rdOC15IojIRMj7vo8KluNoZVTCmWnIYCP0YQSRLjSMDgAVWYubHlY1ew5yuRigSIN35mdK9B3hMEQqkPr3mEnGaaNohnhbF5JgiTOFHSkH2AT2oPvfBoNW94rap9DyXUqzvhgfuECMom0JTFWnoAdQ03/Qz3R64gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ksMTYUNQXx6geEiCpKFQZsB0cPF9qWCTve93zZtSTdk=;
 b=H2DQfGDpuFDU3q0pSu+WuWBe/FBdgJf+tIp03DPaQkBoCQ9GdKg0A2gD05A0NgD3zvlKs58eGdHKl4/eah+JvkmrT6aCcG7W/iokYU8fP6P0nTGZPIjVc0yutJRwl8RtSi6wW9ZYXQkm2EsC3teB+JCD3W62tzIO9WmmTsotVUTg9SkdoS3L1D+MbMbvvs/NzldT0wYQlQ+yUk/P/kDCBbza5W6NVz0bi1uP8L0HihGr0VnLpCX/bAKB34i+p06L8OlUKHiWm5NTttj0EnpSoYUAJ1Q25yVYFAdDfke/9opdKHgUC+989ouxKYZhPhnm1+bk5B9ogRGo2yDxPkclkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB9SPR01MB71928.eurprd04.prod.outlook.com (2603:10a6:10:1d2::6)
 by OSKPR04MB11365.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 03:15:27 +0000
Received: from DB9SPR01MB71928.eurprd04.prod.outlook.com
 ([fe80::7de0:d305:dd70:1608]) by DB9SPR01MB71928.eurprd04.prod.outlook.com
 ([fe80::7de0:d305:dd70:1608%4]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 03:15:27 +0000
From: Alex Zhou <alex.zhou@oss.nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	sherry.sun@nxp.com,
	luiz.dentz@gmail.com,
	marcel@holtmann.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	neeraj.sanjaykale@nxp.com
Cc: amitkumar.karwar@nxp.com,
	song.xue_1@nxp.com,
	alex.zhou@nxp.com
Subject: [PATCH v2 1/2] Bluetooth: btnxpuart: Initialize power save before HCI registration
Date: Thu, 24 Dec 2026 04:15:18 +0100
Message-Id: <20261224031519.1159248-2-alex.zhou@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224031519.1159248-1-alex.zhou@oss.nxp.com>
References: <20261224031519.1159248-1-alex.zhou@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P189CA0003.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::8) To DB9SPR01MB71928.eurprd04.prod.outlook.com
 (2603:10a6:10:1d2::6)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB9SPR01MB71928:EE_|OSKPR04MB11365:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1f09ad42-0666-4930-b748-ad9614b7899a
request-id: 807f9709-434a-4103-adfe-08df616c28a6
X-MS-Office365-Filtering-Correlation-Id: 807f9709-434a-4103-adfe-08df616c28a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|19092799006|1800799024|56012099006|11063799006|6133799003|3023799007|261009223027099003|22082099003|18002099003|261026121527099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F0Rf47fv71k9uA8qWZ/46ahWBF5plHSTywR+Fgj0MQH/TEDxNcg+sjXxxuOUbOkQPRHFLXQD3oPUGDtxNSTSbflEXF1i8hRqLJNEu45VDlBmK/nKWIv/FSRhpsezOMT8O70dDPw3LBC5uYoieWB5LY0cnkTQsbAAMidhkTWkSh74UGYknoeX0/vfNqz3Hu1SdwzFbLuwAqRG7Z3N8ulkcw6CzCfH5wZZPzvJz0AypJ1a/D2XSto1lB4CnYzIQs/ex1p/U0W+AlVVC9UJjoprzC9AENbScLUs+12a2kptiHw3dE9b9KQuOvJPPtEIvU6mO3NJmFS3lGYmRBQHhy/dJaO7GCK7sGt9mXT+B4T41CiQgyFp+KrTb4yWvx4CrYesDsHulV2kszouU+qnSeac6VNVQ2ozk37L4kDQFlsY8SrdPWOAvgL/kAYG0g7q6pbJcXZvGnE7arFkDo+VIkK1UFoYsG31VVzpR24r4YXzv/LpMPi2SaoikayCnsIzhR1OL4ZFR7jwvqGWSh4M5+bmaFdLwZ/Me49RALvcYf1Hy0As0rQvFXypXNwrrnvjZwwQhWwEbN57SkZZXnCV+MoWTZHJFiMoLDJT+WMdOzkQ6aA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(19092799006)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?j5vzFAaG2opay9ShiszuzXpzBReei8d9xwbDI6I64Bfews0/A5D32nAni8Wk?=
 =?us-ascii?Q?UOB12LDf6NDitsw7ILAF6aF5Zt+VuPcWmnqJJ8n+d0fGQHTVDKvrgDaMyn41?=
 =?us-ascii?Q?w4UQ6CP6cSUQ4upkiW8tbA22mMemd3ShETKnpr9S3FXizYEI4BiUck4U8cJ0?=
 =?us-ascii?Q?jRVqn9fZyQcxqqSuwkUxNLQ0NCPn2WnPvyClqm13i0HKD81n+4M2aSKGlzIY?=
 =?us-ascii?Q?QcoMNbeBxv783UITb2F4uaByfM1kFcdUNYysl8O47u+Uo5Bf1iDIgl/ggnvE?=
 =?us-ascii?Q?YUQZyZn+GP9JdlQLfePqNHsVq1f4C7MwlbWiJX2c9YHHBdmFkuDe28UUKFeT?=
 =?us-ascii?Q?A/Qmte32OyNnEhtlp7jPTtJj5d51sc7vqcnWn/pSGJesEUEEkmwCTrBWPKSG?=
 =?us-ascii?Q?YR/dMazQhRoGYLUexTH3XMXY/0SKaZ8araBTf9z3wIN5r3vdbvWKOQi2O9Rg?=
 =?us-ascii?Q?F2jnSSFTe2pBrBR1LhixEpeFFW2voMQDAR9bBjW5530R4HMq71hpRryn3qev?=
 =?us-ascii?Q?0AaE8iEVqpxTskDUbkc1BW7zM/joXuwNF+qA9s77Nyqc+gS7oQrKDOnHLimt?=
 =?us-ascii?Q?vZUZahWXa/7zSNttRFjuMZWZbuFO53fOhS/hS3oZpD3eIxaDUG85UfchouHS?=
 =?us-ascii?Q?xrpgsNwP+Ls4oA/tOp7JQg8afqVTSYffhvnzuqZd35RRLRbw0Oyx762tsXGt?=
 =?us-ascii?Q?nEQkCiMXpqGU8GJPs7zkZvXh0V97LPuabslnX+esCKrYXdE8cU7fiBu00wrE?=
 =?us-ascii?Q?kt6kyWLY4RbyBj3b1lS+Q9y+c4sXEoLBviuiF8rES2XvJ7aHW+d6HTRQs97K?=
 =?us-ascii?Q?xkvLOGLrvrHsqyWK3k6EQlc/6tP0R+L+GRuj/vGxNDtfEfWORxNOGskedwyC?=
 =?us-ascii?Q?KMJEeJG+FLIDkR4GCcov4K7vaBODCNSeWeMxmq2VGLvoUghMeZ48XUPNUKD1?=
 =?us-ascii?Q?XMIuVsOfPV2t/BRP+PKzT8FzCyeWVUp0XVvCeUqlRR55SRi2FMV3axvKDJuk?=
 =?us-ascii?Q?RPBR2f8RA/n3pY4CIDMasSmDoJ461qjrkbHdc7T3xSSssk4EEjKEnGEhvALP?=
 =?us-ascii?Q?tIAGGIWBTZy5cgH9DoYvKdWF2sIp+j9mKZ8OPLL/sswdBbBpCYNR6DRwRfkO?=
 =?us-ascii?Q?cfJDXZ1dAcE+cYGSbQh8Oi3H3DcVnEet2Qca2EejuZ0AaLacsPrn2SJWS74T?=
 =?us-ascii?Q?3PwmbCnhiGMlBNnL2/ZfS4SPfEjINmWkb+rBlql3cZ/wYLfkXGatFYDa2sbS?=
 =?us-ascii?Q?IpNB0l4jzH492Sc/Y5iXbCQkJkPKnNEy8+rf6uv34MUsAYCAL1JxJSikUuJU?=
 =?us-ascii?Q?6Obl4ngCTAjYjB4Pv6/OYr/hGkz+4DlqbwC0qu+BWr7DYarH8UNheRMSq3cW?=
 =?us-ascii?Q?s0avaGgUWvTtcx9WhfI3VruseElDz2YsOuOpL5c47Io3gTOzvHiGkE06v5Hb?=
 =?us-ascii?Q?uMZ4i8vF+GZCQJSxVI6brgE8RNWsd+7jwETdTQgsMc8Vu8e019qup21xPKKC?=
 =?us-ascii?Q?9hj2aINUlntf9VfzjN0ABdpCLGi8kncnSRI64am/7/IElZ1i4N8FUl3GvMml?=
 =?us-ascii?Q?jsGqkJVrioOI+3DHElTNrXt/mB0GefhHzPA6kU7YnmrxvPIIMgaYtdUjTsSD?=
 =?us-ascii?Q?GfVpM0d+vLCf5vSBB5zyCD1g7TVZVB5tkqIhomakPbMerWTIfVZZfz5EFo6y?=
 =?us-ascii?Q?7CK82/JSbb5mzTn2gt2+xM74UlvAfI3cE5yge//N6Rm3zzFTdQLETtGv1J1J?=
 =?us-ascii?Q?tjxWSivjBTFBkRZrNwGoIu/8iU66zoKOotlgNyPiCTqGwt6mkOJu?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 807f9709-434a-4103-adfe-08df616c28a6
X-MS-Exchange-CrossTenant-AuthSource: DB9SPR01MB71928.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 03:15:27.7226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4BuPI5R2eyA+Ofr50rQKfJhl1HM24K+x6iKGt4Ihg44+oI5jG6sNklAufyc/LTss2SwK57haKQF1JjQL9otliME8di/8INZsv65/f6JlIAox+U6SR5g+6XtU8VrCTX/E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR04MB11365

From: Alex Zhou <alex.zhou@nxp.com>

HCI registration queues power-on work, which can run setup before the
power-save GPIO, mutex, work and timer have been initialized. Initialize
power save before registering the HCI device, and return the original
setup error so probe deferral is preserved.

Clean up power save if HCI registration fails. On removal, unregister
HCI before tearing down power save.

Fixes: 689ca16e5232 ("Bluetooth: NXP: Add protocol support for NXP Bluetooth chipsets")
Link: https://sashiko.dev/#/bug/linux-f6191ef9-8532-49bc-88cd-d748690d3881
Signed-off-by: Alex Zhou <alex.zhou@nxp.com>
---
 drivers/bluetooth/btnxpuart.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index 5c730e336114..00180a9ff1f2 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -1944,24 +1944,22 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	if (bacmp(&ba, BDADDR_ANY))
 		hci_set_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
 
+	err = ps_setup(hdev);
+	if (err)
+		goto probe_fail;
+
 	err = hci_register_dev(hdev);
 	if (err < 0) {
 		dev_err(&serdev->dev, "Can't register HCI device\n");
+		ps_cleanup(nxpdev);
 		goto probe_fail;
 	}
 
-	if (ps_setup(hdev)) {
-		err = -ENODEV;
-		goto probe_fail_unregister;
-	}
-
 	hci_devcd_register(hdev, nxp_coredump, nxp_coredump_hdr,
 			   nxp_coredump_notify);
 
 	return 0;
 
-probe_fail_unregister:
-	hci_unregister_dev(hdev);
 probe_fail:
 	reset_control_assert(nxpdev->pdn);
 	hci_free_dev(hdev);
@@ -1992,8 +1990,8 @@ static void nxp_serdev_remove(struct serdev_device *serdev)
 		}
 	}
 
-	ps_cleanup(nxpdev);
 	hci_unregister_dev(hdev);
+	ps_cleanup(nxpdev);
 	reset_control_assert(nxpdev->pdn);
 	if (nxpdev->pwrseq)
 		pwrseq_put(nxpdev->pwrseq);
-- 
2.34.1

