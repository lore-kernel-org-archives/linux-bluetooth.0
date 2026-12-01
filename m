Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796105567;
	b=GjkRCd+a2J3uAoXkIEq66tEtTElDHNOObhLlO6A7iHQzSw0Z4msAYtHqJ4LNn/vH1Mr0
	 3357KT7JS5NKHxp0CgVSD7ArKc43+q/ZmJyX2/jzNt3YPWXBcXJccCTtqZyJdzNzuklMG
	 ltTE2XIf3+SMq9gYUkl7eb4dYiQKXdec4jZGo/Vupae70OS9wBDMQBEr6CySr2QC51e6H
	 2DVcszOuXy4cf+AjVZlsLWgomlE3UN6gGbARCs8kDW9FBnYX4t399YJ8DhOMARBoOrTJS
	 wDCTCgOyeKYC7cr7I2tR8i8KPwAJIRts3VKB9ERqOrA++AUku2jcq9TpJg6Wt+E2Ziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105567;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=oyyLK49HgGLnAhI6d6x4gf15TUeeaMq+26DF9R42BJY=;
	b=h7Bl+onTSMyRt1gi/pBMOODdhGv8QTMTbDAmGEIvmR8UmGQbZzrnGthw8v+d5cOoY5Ra
	 T8hDxmofIe7JJJewNthmy7XgMiIfKk19K0VKHK7XYTTVGNC5X7O/dTfGn2iYcPHxAfqRA
	 7zjjVN8vorF1BSeC8XxtX/Uf+wI2JXh3jPUrY9YeK+6xvx/d15hNT8rzgisVneGdeLQNh
	 tc73d67B+UdDZ9s+VPodrvQJ8DQlmVdjNR9apGtSYn3Vw6+a/GmcKVcFfPDFQC9O4KmcD
	 pHV9q2dhNfGuzXP5U4MLBO/kQo6hIxfMk6qZJiGNmAILep6MP2GRuB9mAn4Hy8caBQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YQ1e7LZE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.50
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011050.outbound.protection.outlook.com [40.107.130.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAC0606A31A;
	Tue,  1 Dec 2026 06:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YQ1e7LZE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1M7xfurHxpp/hwdhJoVCpuljqT/CLsGqRxIy2Bqxc88RCagyCBh1X+0BWvjhIxphJp8NF4ZG6RxnSHR/45jUjd84TGXIzJgTL6QItprdXeBwd/WvEfsdwQCJEYofKStdRY68JDncbGsdmsu57AiDkYwX76zuCpnAeglpPGZ4mlxQcflgQel4XyjR3PEKT0Dncdj3wdTH5yPUjHGuezlLzvyyUVpcSeuiNzdkBZOUebNDZ6ZmF76+Fam/OsnKq0pAUydm8jR7Q3TitwpiwsHjBznJVfS2TmkNWcTU651b7+Wnozwz0pieWgoYWo3sqV1Qm1C+kyC1igrImvEc+s/bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oyyLK49HgGLnAhI6d6x4gf15TUeeaMq+26DF9R42BJY=;
 b=jHQbNDQTHWZTgnS7a30hBiECFGEIn8IHzmHraZXaAft1fBH1jLvXp3kHReYRMdE3xJlrFUaWLOKbPu43MSIn0Xovc0gyKsaJBZF6/eQ1jIm9kKUA6eYj/pTP87s0Zh0yrHBiJQrkULm5RxM++GvljWeohtv9gBNnoveghGe+Lj6QVfa9/IYiC09nA0EZi/HZJWtq4yseE2Fzd7gbpa2aM/KAUdY4dPQOkGwrygvKC3fMuV0fooKYJhgTjYDpAlshXEEASSYE1uV20ApX+ta5PlwmaMZNywyvwIDKJi7Pa3CUwHt1vOQFTPwOJOK0S7PNHa2wLjPKy2PXH8hdVDd2pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oyyLK49HgGLnAhI6d6x4gf15TUeeaMq+26DF9R42BJY=;
 b=YQ1e7LZEX8eSeG4vKGmVdbGhmzb6JnowCSzuxHBE68EJKH782u+guvvXUAaISyN5wTsPHbKnKBma9bVFphhIL/Ndx8rqldtwMrkgwX+mOH6FQp7xy6cgUoGFd/JFtA5j0gxG4A1Vl2+ifkhH/SHRHoUASQDBt7kGdeTAf2sE3nY9BPv1FdvuNRL7wJgTA8AGAT0EirQtQK3PeZ6YF4TTEp2TZjkDg3S+I0yINOYF/lbASOQnrGV9IxRK8Y0MOwc6lwR3f1ATszWJ62TVGRP/GMCHnG+GjhXlw8y/tq6zAXvH9S88HXiDnRS7vZ2XoTwh6K7L+uq2rRy6e9W0zBHa2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBAPR04MB7335.eurprd04.prod.outlook.com (2603:10a6:10:1b1::22)
 by AMBPR04MB775636.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 06:12:43 +0000
Received: from DBAPR04MB7335.eurprd04.prod.outlook.com
 ([fe80::b593:638:1155:c067]) by DBAPR04MB7335.eurprd04.prod.outlook.com
 ([fe80::b593:638:1155:c067%6]) with mapi id 15.21.0662.004; Tue, 1 Dec 2026
 06:12:43 +0000
From: alex.zhou@oss.nxp.com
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
Subject: [PATCH v1] Bluetooth: btnxpuart: fix power sequencing and baudrate on reopen
Date: Tue,  1 Dec 2026 07:12:37 +0100
Message-Id: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0187.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::9) To DBAPR04MB7335.eurprd04.prod.outlook.com
 (2603:10a6:10:1b1::22)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBAPR04MB7335:EE_|AMBPR04MB775636:EE_
X-MS-PublicTrafficType: Email
client-request-id: 28e8ed6d-63be-4f54-bb8d-6396a3cf4013
request-id: e2bd341c-6d5c-4570-608d-08df4f721c9a
X-MS-Office365-Filtering-Correlation-Id: e2bd341c-6d5c-4570-608d-08df4f721c9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	IAIa3mkc8lFw9A/6+sLTc8Ftj8HnYErNXty5Vv6SnRn5708VcFqy7Bi4+d3Ix2UjMqNrWoVQcLxM0axsrp/2eLGDilmJLqCmiehyVQMADqe+auZ2uIsnVU7A6Bif1hrrFJULxe+LSOWdSEJu14x+ax/vUG3EvkLuvzSBTatILlXNwjHLvc3mYvUfFdhSIIP7Hz1I8aFnFqlRKwup7ah7Zzlg8vaOLqdDg0/FSGHf0Bqgk7rDfc7gJbPsMq6l/hCkhKZQZsWyo0dKqNZKhyLR026zWyh4U1WuyzaUmVygq4FuC7zlznbdDXA4xIt+XtZUXl4sEBdUOWPW6KcQ2RGXnedwi1XeHOX5vnWDmK0gbkBgUxMIWfgWYoBMzJMe2JOSkLNa8EauOuJqp9IF+AJiCGwCrivbztxmN/DYN4vRjoF63iWzvNjhzqLGjX/bmexbGrwbm1eHBvl6s2VLXiLq+wf5Ds39oNN2V+5Z4GowzAyTo4nwly8unVUtP6LgqKMcbuBGAHI+6VshDD9c4QWrTXjQ+s0J7EADo+MSjMrCWkzVmBCoYMTAqoY3b0VtOP07rnwZkAXAb074ua98plkp/ta2Sp49SNd340//pk2rDrevx8JMy3veX5mMRj7HbXDpQ4JbO10Y03YFIWQKyuFIfVqeFUEP1ynhWEj/Qvxi9oU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XY3StRmFoE0w4WSGqeBvPMSrJ1QYs9aaCvzFy372IPtKNls53QBy0kguLjZI?=
 =?us-ascii?Q?zKjMPz+F0p3UNxOFFA5QH9D0noLKaGE4Npy0qNXLlS1SN1EHPpE2uyKrcuJz?=
 =?us-ascii?Q?FixYxNrmRaJeZisKU+YJFE58tQAjgivHJl06KdsiXcE+N9VpWwurYBmtzGYM?=
 =?us-ascii?Q?DJXkab9qRymX+42ixLIoJ9iQn+mZSMcZ/A19cPRl+kTu8Zjm4FAgQG87nCLF?=
 =?us-ascii?Q?iNdkuHuWx9YijUvPhXxVZ8RLckMRgclKhqjfH68Z0LYUs9Re5n+WdJvS7gPq?=
 =?us-ascii?Q?/LEN/t2d9BO/fLTJJgfJiV/FFv32ZsEc1SyPLuFqpwH+SC8xnJ6qTfT/X8+q?=
 =?us-ascii?Q?RI23SLqVjGEQzXC01HuoB2k8iNZ90fWIkF7o6Un9gkEJfAbwUwFuh+RX2aU1?=
 =?us-ascii?Q?xzO5CWgTeL9NIH0coWSu72KGIXP4Q1OUvispD+UNuYr1Usd68Mxsz2KdAa5X?=
 =?us-ascii?Q?dKrPcC33CVJi26m4w9w4jmELntEUgNj6ihKdtmOXY2bpFpPeRAEHikEhGL7A?=
 =?us-ascii?Q?teZ/K7zRKkol3UOX4c1UaOfaxJ0CvKqRMr0N0+V5hmxPGicAMy8ZlYj0ssQ4?=
 =?us-ascii?Q?gvHgtkpanpq5Wa8H0DiVARhvxJj66OihiMtrKdHVtCnVY15PZXIXZx+kuaMn?=
 =?us-ascii?Q?RcLGC/iWSnm4boxILzHhD6rT1JlxVym7Uz6JImrWb5QaxwE9qiN041YIRjoC?=
 =?us-ascii?Q?byh6g2FwfBBW/7qSMIzCwVF+m51IrTJmuwav9KdhqKaD2coNkjxAPKc8HHf3?=
 =?us-ascii?Q?TJ1RqRnqk/15ssa4W9b9SYC5ZORrpyg93wmxO11HYj99gxBEilvCDyJJyJ+1?=
 =?us-ascii?Q?p8YVtkqP3EwY4SP6tqd3t7eJCHFCTZ3M8d/6r7NuZE900ItYUHPKy7bS1As+?=
 =?us-ascii?Q?J8R+8WM+vZ+xfQ0ZBPmwEo/7x9mTPCNZGSDupBuIwcXoC+XT+wqoR+vNBdVS?=
 =?us-ascii?Q?YGHwxNpG/b/4xAuBN8cM+w0wbrO8aIg5Vpc/u4OloimtjvuH1zWK5n2xVQYT?=
 =?us-ascii?Q?Gq8GqwJMQ+/wWArZmZC5e/GGpWUtZ2A3aSPFJK7YQ0PcJqM0mAEnRMJjYAIx?=
 =?us-ascii?Q?wsVZBzHF0OYRlOEGXGe3iT9bApnpkft+M6J8yWhmDhfzsvSsx+7BZ6whdZDH?=
 =?us-ascii?Q?ZCENGcRHa0PNkIjTyXA6To0Hxh+UtB6bK7pzPcuk2vBbFdalqvOCNHpdWvXU?=
 =?us-ascii?Q?YXUPWA8JEWLcbq7R4mG0EL5K/RKdhWLEw1PmWLs9UJAjXrTecLQGjiCA4E0y?=
 =?us-ascii?Q?9bN1AAJQ2EazXHhHmw1hgcbSIWcAFadQ1YeT/gMibCK1qF9vC3H41dDXqs47?=
 =?us-ascii?Q?+/Z3Ai+yIwY5dVmuns/NC+64EWB6lGmyA4dLFLZM795IXKBBk/bBA2b88zJv?=
 =?us-ascii?Q?G6Ajff92ifJBGGB2eTBL86YBN84s5IlfThFQ2wkF0mM9Q91GYWkuoASk8VJk?=
 =?us-ascii?Q?+0w94yxF3NGHlHeGxBJOdv4o9YbgR1r5Hv3TCUbaUay9wr9msWrLX/gdv2K2?=
 =?us-ascii?Q?cz8brlyJ6vM+c9CKCrtQKspN60XuECXmjF0YqkkIDYiID9iDm6t8wMt+voF5?=
 =?us-ascii?Q?fV4XWTxIkJzhMK35zlsDOFcWk1XOKnS2TrdeYKq43HIbWjeY2/TF2SvDXvWd?=
 =?us-ascii?Q?AedQN0iqDrMjym78yIYMI1faMIeQc6Ch+7h7RfPgTxf+z4STwjsW+3tpf2EG?=
 =?us-ascii?Q?8uPwagmv4F5fqwUQpFUaALMTVXx/WmW4Y3SUCMjH0VmIE1igDzU9e/pU6erC?=
 =?us-ascii?Q?i0laCLMok5MzApaHIYrhcRWj5hlctnQirUVCFLTdARtyEh3/rWXl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2bd341c-6d5c-4570-608d-08df4f721c9a
X-MS-Exchange-CrossTenant-AuthSource: DBAPR04MB7335.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:12:43.6600
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8WM5gTIy4ttZg4arrThW1IM+NcazY9H0lVTPlM57WVMRx2d8nwbk5Anx9iNkv5Xp4ju2zx1ebJwOdPRMwKPasSBFbPuPoqUKP5/n1qa+MnBC+43JVN2r5KmNjaoQEB4W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB775636

From: Alex Zhou <alex.zhou@nxp.com>

Manage the optional vcc regulator on HCI open and close instead of
keeping it enabled for the entire driver lifetime. Track the enable
state to balance regulator references. Release any retained reference
on removal.

Separate reset control from regulator state and enable non-persistent
setup when vcc is present so firmware setup runs again after power loss.
Close the UART if regulator enable fails.

After firmware download, initialize the UART and tracked baudrate to
fw_init_baudrate. When firmware is already running, restore the tracked
baudrate instead of unconditionally switching to fw_init_baudrate.

Signed-off-by: Alex Zhou <alex.zhou@nxp.com>
---
 drivers/bluetooth/btnxpuart.c | 78 ++++++++++++++++++++++++++++++-----
 1 file changed, 68 insertions(+), 10 deletions(-)

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index 5c730e336114..1d8e54229567 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -210,12 +210,14 @@ struct btnxpuart_dev {
 	enum bootloader_param_change timeout_changed;
 	enum bootloader_param_change baudrate_changed;
 	bool helper_downloaded;
+	bool supply_enabled;
 
 	struct ps_data psdata;
 	struct btnxpuart_data *nxp_data;
 	struct pwrseq_desc *pwrseq;
 	struct reset_control *pdn;
 	struct hci_uart hu;
+	struct regulator *supply;
 };
 
 #define NXP_V1_FW_REQ_PKT	0xa5
@@ -890,6 +892,40 @@ static bool fw_dump_in_progress(struct btnxpuart_dev *nxpdev)
 	return test_bit(BTNXPUART_FW_DUMP_IN_PROGRESS, &nxpdev->tx_state);
 }
 
+static int btnxpuart_disable_supply(struct btnxpuart_dev *nxpdev)
+{
+	int err;
+
+	if (!nxpdev->supply || !nxpdev->supply_enabled)
+		return 0;
+
+	err = regulator_disable(nxpdev->supply);
+	if (err)
+		bt_dev_err(nxpdev->hdev,
+			   "Failed to disable vcc regulator: %d", err);
+	else
+		nxpdev->supply_enabled = false;
+
+	return err;
+}
+
+static int btnxpuart_enable_supply(struct btnxpuart_dev *nxpdev)
+{
+	int err;
+
+	if (!nxpdev->supply || nxpdev->supply_enabled)
+		return 0;
+
+	err = regulator_enable(nxpdev->supply);
+	if (err)
+		bt_dev_err(nxpdev->hdev,
+			   "Failed to enable vcc regulator: %d", err);
+	else
+		nxpdev->supply_enabled = true;
+
+	return err;
+}
+
 static bool process_boot_signature(struct btnxpuart_dev *nxpdev)
 {
 	if (test_bit(BTNXPUART_CHECK_BOOT_SIGNATURE, &nxpdev->tx_state)) {
@@ -1458,9 +1494,12 @@ static int nxp_setup(struct hci_dev *hdev)
 		err = nxp_download_firmware(hdev);
 		if (err < 0)
 			return err;
+		serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_init_baudrate);
+		nxpdev->current_baudrate = nxpdev->fw_init_baudrate;
 	} else {
 		bt_dev_info(hdev, "FW already running.");
 		clear_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
+		serdev_device_set_baudrate(nxpdev->serdev, nxpdev->current_baudrate);
 	}
 
 	snprintf(device_string, 30, "BTNXPUART_DEV=%s", dev_name(&serdev->dev));
@@ -1469,9 +1508,6 @@ static int nxp_setup(struct hci_dev *hdev)
 		   event_string);
 	kobject_uevent_env(&serdev->dev.kobj, KOBJ_CHANGE, envp);
 
-	serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_init_baudrate);
-	nxpdev->current_baudrate = nxpdev->fw_init_baudrate;
-
 	ps_init(hdev);
 
 	if (test_and_clear_bit(BTNXPUART_IR_IN_PROGRESS, &nxpdev->tx_state))
@@ -1707,9 +1743,24 @@ static int btnxpuart_open(struct hci_dev *hdev)
 	if (err) {
 		bt_dev_err(hdev, "Unable to open UART device %s",
 			   dev_name(&nxpdev->serdev->dev));
-	} else {
-		set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
+		return err;
 	}
+	set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
+
+	if (hci_test_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP)) {
+		clear_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state);
+		set_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
+	}
+
+	err = btnxpuart_enable_supply(nxpdev);
+	if (err)
+		goto close_serdev;
+
+	return 0;
+
+close_serdev:
+	clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
+	serdev_device_close(nxpdev->serdev);
 	return err;
 }
 
@@ -1724,7 +1775,7 @@ static int btnxpuart_close(struct hci_dev *hdev)
 		nxpdev->rx_skb = NULL;
 	}
 	clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
-	return 0;
+	return btnxpuart_disable_supply(nxpdev);
 }
 
 static int btnxpuart_flush(struct hci_dev *hdev)
@@ -1888,10 +1939,13 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	if (IS_ERR(nxpdev->pdn))
 		return PTR_ERR(nxpdev->pdn);
 
-	err = devm_regulator_get_enable(&serdev->dev, "vcc");
-	if (err) {
-		dev_err(&serdev->dev, "Failed to enable vcc regulator\n");
-		return err;
+	nxpdev->supply = devm_regulator_get_optional(&serdev->dev, "vcc");
+	if (IS_ERR(nxpdev->supply)) {
+		err = PTR_ERR(nxpdev->supply);
+		if (err != -ENODEV)
+			return dev_err_probe(&serdev->dev, err,
+					     "Failed to get vcc regulator\n");
+		nxpdev->supply = NULL;
 	}
 
 	if (nxp_m2_connector_is_available(&serdev->ctrl->dev)) {
@@ -1944,6 +1998,9 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	if (bacmp(&ba, BDADDR_ANY))
 		hci_set_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
 
+	if (nxpdev->supply)
+		hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
+
 	err = hci_register_dev(hdev);
 	if (err < 0) {
 		dev_err(&serdev->dev, "Can't register HCI device\n");
@@ -1993,6 +2050,7 @@ static void nxp_serdev_remove(struct serdev_device *serdev)
 	}
 
 	ps_cleanup(nxpdev);
+	btnxpuart_disable_supply(nxpdev);
 	hci_unregister_dev(hdev);
 	reset_control_assert(nxpdev->pdn);
 	if (nxpdev->pwrseq)
-- 
2.34.1

