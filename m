Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082136;
	b=ZeWIkj7B8wXIg4B66q4xqomiwsFMAsLpLZulXD9sWXBND5f0C2hxGQbUyH97YtX6S8Ml
	 VvVcWcSTZW7Z+yOzRlLoD4cV+EEOdjRTJtgIgpU/P02sMskfKeeiqoP6p4pEok3BROm/7
	 rqNkGKvg7+vQkV0+Li3Lxg1Jg/0TsKpEPsh/hRUQcB1fckil2CFU0M7MK9uQ8I0IE/w9T
	 g1rwk/YcU/1GVwSjjmhkXmr/dq0lYiK9TIbwOA2WCYRUjIzitLKnJdejdcMf5yl9h6LuQ
	 Z0mwOQTi/7dqxRp7QxQcHXC/3ZcpIGJco6BRj3isF5VKAUtWv1adw4kik3HD96SNrOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082136;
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
	bh=OFPLsRgTB4FaHuZvmBc6BMyujcW3abHGyGNzoFmuPZI=;
	b=USLHn1Cyp4xrzmzyvphyXv89BhGvWR+iuzLfd0ZM6ELaxd2TlLt3XSTgndMDsHUz5h3g
	 AalppPevrW0YVmyJvvGkFV/HVllIGwdGgPZ5t9lqkgvwX6yE+kMTPUS1CKYKoUuBu5Xkp
	 DJ7hLjGwYJ9h6/8NqHRxh+WpracLQCh2z1Xj3RnPoBbNAu8ewwqKez3LgAPT324YN8ejF
	 64kVu/5CU4tc6yeh5H8SeVtHffXGUc70k3lE1K4AZVeTk0VB27HtIlheo05zAXeLdbC4Z
	 RRlcHYsXws3TTw4nNVHSiOqcvHkzHepMEGI4pXkYE2dCTo6km8GvfmAevWnggDE1AHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SUbn4ot9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.51
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013051.outbound.protection.outlook.com [40.107.162.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11D1606A33E;
	Thu, 24 Dec 2026 03:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11D1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SUbn4ot9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z76DAchE6+BHKtRCkeqha2U59i11LpWKjsIBu6OzjzDw+wiFbRv7uHiLWl7M8Sao7jCVAlD0B5SxcOzZFAB6fYZmZvLPcXa1xdhuBpGqv8MoEd9jJP4MA0mZ8Bg8H5wwJrV298mv1mCQklJRZLesesltZk+U1x4iUZmF4Xni7PA4vNGoFlDaR3Db7Y5AW7muYwdWOF1/7m73t40TSigjO8YcYLJAsdQkYNFaSuhs+KQv8RnXf5MIOsSfq9cHp101gR4YhNSOhqfGiWSkcq4NYkxXsq6kaPSdfK33LKTafkxDj2RdMeiMl9V0sqkeC9xdk0AnN2ofEOkKlEI37Bxxbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OFPLsRgTB4FaHuZvmBc6BMyujcW3abHGyGNzoFmuPZI=;
 b=vgM1JQUIWV/ZnPUqZ7KQyeaZXuyY+4+05ro96ZlKnWnpuzPN9phTgz0CcPV67saSx5ap7GUBGQGO4ls0YxE041cRVFvUg0yeL7v/KVTciPYWFdT+mmlu8bjNsLI7vODeblNsqqjfexcDBU8o4aJIri2gtWAKAndRhY9yTwD0v2BsUgcy6ZsHAWUx5pH3gpVHx0S7uO3enoDGD9HQ+AQgM+PHMdwD7aBghgZ6SFNmSHgmUQFVP9a9xYA4kPq5Yo2OrG50hesr3zda4TdotsSmBZCfKY0y/KAnLoemeYj74CPoYJRSoWLRRgZKDH+RBtkGd4RUWtHq7oBeyjtxXDlhlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OFPLsRgTB4FaHuZvmBc6BMyujcW3abHGyGNzoFmuPZI=;
 b=SUbn4ot99o8+RPRnvIcylws17YiYlGq4UtDLqu8kJeQi05iEylv7LAbl8G53DOkk+M51PoLUp4FdV6YLSzCv/VewkN1WXVXvuen0mK2UiNe8gIqDWI2Qua3HfaU8pJipYQ5q+ryY8RqVNa/H5z5s6sUOR9yi7Z0yYTha3kncHQlaRxWH7EbFrs4HDwbU2Fnqkt0o4OzyTywNPewzMQ0xV6+xS3ZbiXjdXJej6V2sfu9FcldgolbZnvgzXw+w9/rhcH6k2VOxPgHLqzNNQunzjq0DzYJeB5gSvS3/dHcu4IWb4JoHaOhvWMW35ndWsRrD4rQG4ksYMbFrtHGjd4s3Lg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB9SPR01MB71928.eurprd04.prod.outlook.com (2603:10a6:10:1d2::6)
 by AS8PR04MB8563.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 03:15:32 +0000
Received: from DB9SPR01MB71928.eurprd04.prod.outlook.com
 ([fe80::7de0:d305:dd70:1608]) by DB9SPR01MB71928.eurprd04.prod.outlook.com
 ([fe80::7de0:d305:dd70:1608%4]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 03:15:32 +0000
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
Subject: [PATCH v2 2/2] Bluetooth: btnxpuart: Fix power sequencing and baudrate on reopen
Date: Thu, 24 Dec 2026 04:15:19 +0100
Message-Id: <20261224031519.1159248-3-alex.zhou@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224031519.1159248-1-alex.zhou@oss.nxp.com>
References: <20261224031519.1159248-1-alex.zhou@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P189CA0002.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::11) To DB9SPR01MB71928.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB9SPR01MB71928:EE_|AS8PR04MB8563:EE_
X-MS-PublicTrafficType: Email
client-request-id: 68d66105-3836-4096-a07b-8d13420ed930
request-id: 052195e9-a8f5-41bb-6de1-08df616c2b8a
X-MS-Office365-Filtering-Correlation-Id: 052195e9-a8f5-41bb-6de1-08df616c2b8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|11063799006|56012099006|6133799003|22082099003|18002099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aV6HyWdJi4S6vpgb5YXCtlQIYtvbJZSNxcCjDddJCHyweiCpjOHzMA7X5mjeZwSwbmHPLfZjdb21XEsnnezKVc016v4ZezQv5tWrABJ3ObuBP1akkYR3l83/mzBVi7i47d4/KQDflYdi12J3z73qWNdjl1yWZFYNA7lvCCqlwZzPoZwe5v9IpMeD0XfJyjhqQdJvG25yHwRHBMsMeeAlCkLrfzMUk5ZXS5C6LfiALCtxjuAc7KKbD5hoe58m36BXyiqerJ0xwVHAKgj4RaV/vX7bgoPnP5aNApvddMGoB+QvbBw5pd/hC6PXq4szCgKc+n6Gra56NwnUjZKJlbukY+NV7jCwkTZS8XDMC/J5e63uJhrhB828UxSJxuszwUwpOjMzKWxMuBfaK0OUbh/v9LrnOKHG2PDYJSvay0PPw4MPH8ZcR23hYkTWhW90WowXtyN4UompmiY/5bhvDs3fMyHtZm7AZsnTfFT9vXOVNtRAZMf+1q5TXJ8+nY6fkfyza9gmZ4vIV7hNeUCIcVeH2oDDFzEeWG8icrN1qyZMpe3uAQcNcGaIRYKAYxpHRzoO4QCRn97c1VM6nlb40QK/vlOr9flPe0amYPrityDTAl6JlHofPRJk3dkN1yI9xcaeeO1v43UW++bI3oKfQmP9XdeaZGN8/EPJrc4/ed2wJlM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OnOrzFX5ZMAtJDsyA9MS62hKcsT5Eb+n35WGLTHeQBLU9ScAFpyD25/B7NXS?=
 =?us-ascii?Q?jvnKZLAF15fD77LqLxtFf20GTfG1oExGIUTWss0SUm8Rsv6AUa03MVO06yZd?=
 =?us-ascii?Q?y3d02w01HxgpnslNpkOs9Y197DSpn+YxkUcvYAuEqfwXeoTlmdFdc8lShOlC?=
 =?us-ascii?Q?e6nBh+hJ435mkKT277OdoHUoB8/f2TRfwZaTXn0hQplCCUP+BVPHhpf19DuY?=
 =?us-ascii?Q?ZyK8DMTbwf53Fb8vtxx+Sk1Y1RclYBT+x2htaOPjFvMjjUCAgu/Owk46Nkvk?=
 =?us-ascii?Q?KlUBHbjEynNaAB4HuXe9uFfCxF2GJGQ+4qWhJXUlVBnLJdu4O1CirV/iM2qo?=
 =?us-ascii?Q?0IsAy1d0oeBaj4Ke66orJhvCj2lD6U0RwfGuwXwIvPYq78FqbQE3O7aumcj9?=
 =?us-ascii?Q?jMzAIKREoCnAnXkpyADX0sznbNko5U6ZEmxqe15gTpBD7L6HNO3BFTTP5YgT?=
 =?us-ascii?Q?PjN5MnjdOhgQ3q6WIfCqW1wkFkgKr3rFhABEBL+9vUAoWmqXM11RpzRIuzNv?=
 =?us-ascii?Q?b7WWR9jPgL2Iw3/UmavY1SRHfIMDKI9tN/qGRYQhbDHWOS2Wihnidr3vMHwa?=
 =?us-ascii?Q?B8HMta99+hrZBQcjtvwuIp+lSU7866XgDqzgxqbrQdCdDcRP839JMd1SqvWw?=
 =?us-ascii?Q?/XcN1xkdrFBT/h7/zh38nls1peKaLlbMWbPGt9vK8DCDbgMzP0l4KnZipwO1?=
 =?us-ascii?Q?Bfn++3BWHb6Fcfdm0ynfdjhiKVhbGxncvyeiSXCppFhZEniIIqZQmeC9rPsZ?=
 =?us-ascii?Q?80orHndbgtisDVmqSVO6Ydnmfr9Leu7wssDXY1LEV/O5aFr3VYtzhhgIjWIz?=
 =?us-ascii?Q?4Ouhy+W7pDnETHPvgOUlOFIbH9SWdOcMWpxolgixLhA/pa3p2oMQFClsNGH6?=
 =?us-ascii?Q?QwHm9RhKdZFz42iw4ii/zBl2kzgk2NSBy/F1Kydg1YkeapVCuIYjQmrn5/vT?=
 =?us-ascii?Q?wDFGy4qUp9v0MpyTCMbtWZtmAoJlypMzSwpVtMUFIl+StgddonVJWdMRF/ig?=
 =?us-ascii?Q?heWv2BiDbPgrH2kI04OjSWBdYfvCCKAzhi6cWvSDXnDzIjrS+kSPHs5pD0i/?=
 =?us-ascii?Q?iqFDWeNOsLTADQTViyfybBQzICN7vqcMSVTTNq73VyWU2OUOtFrxzx2N2Gnl?=
 =?us-ascii?Q?Kz3wktpaM74KS19WMRfwShN2mmT5u0lW7zM50tZhdAsp9Pb/LsQpOajGGiYi?=
 =?us-ascii?Q?26SBfUY6q6Xx3nmGu1PqIdSYufAtZyDfntXiwi8lD7WSs1HT/scCQHzYI40A?=
 =?us-ascii?Q?swFiDmlGLsfpu/rCxhgz5GBcGGVVljUScWS3SI6tl0bN3TdjxPE4hB+OOUUQ?=
 =?us-ascii?Q?YPpaEPJ6w2OjNFIMPWQC/S1VrffE6lIlkq+dKtIItrejoCodG3vg88EKaK9B?=
 =?us-ascii?Q?+LDqsq53qBF5lgwDTZ146bYD6Z9hOHdBFLADRHGOF66hQSJ3ZqaGtNKQYCzC?=
 =?us-ascii?Q?TH570NNu8XtU8rmoUy6RY1IidOux3hFi88q9dJg+oj2KcJw07NqT72wFMHBt?=
 =?us-ascii?Q?+0nVMP6sRJup8uH64IUMm9PMzVnk+/7pYfVNG4vhL1zWu3jn+XpCkekLfEQd?=
 =?us-ascii?Q?UCyrzvSXolXG2xsv4BSUoBHwn4SEFEHN9eBcrRCBjfi3Sey092No79KlptR7?=
 =?us-ascii?Q?kvtb51bQ0ehM53w82JroM6v+HzBQOypeLUUfFFOETKTnNQQudWqxfmuYcp23?=
 =?us-ascii?Q?tc3OmULM833K8DLZwMfbCzVJ0q1+e3n9swLaIWDEr3nluL2KsqcZxFh0WeqA?=
 =?us-ascii?Q?u/5v4ad78X4YbfcJ0Jvj0CxMm7iOdolgkbyrWb/g6RrR9FGryqH7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 052195e9-a8f5-41bb-6de1-08df616c2b8a
X-MS-Exchange-CrossTenant-AuthSource: DB9SPR01MB71928.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 03:15:32.5632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9CjeAHzSSgVshpBAyYf/VaUpD41QLq1DIiqub4GT8r00SNqx2KqX5hus12bBFDAiq7GxQJ5CJ8ZQ1ws484bx1TCFRL7K7s8Ne+8LGgpui1HqZgi7u5NHEO9sQGpMNNSk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8563

From: Alex Zhou <alex.zhou@nxp.com>

Manage the optional vcc supply or the M.2 power sequencer on HCI open
and close. Enable power before deasserting PDn and assert PDn before
removing power. Rerun setup when power can be lost, and stop power-save
work and the timer before powering off.

Initialize the saved baudrate at probe for controllers with firmware
already running. Restore the saved rate when firmware survives, or use
the firmware initial rate after a download.

Wake boot signature and firmware download waiters on removal and keep
the abort flag set. Unregister HCI before releasing the power resources
so the remove and close paths do not disable the supply concurrently.

Validated on i.MX8MQ with a Murata Type 2EL module.

Signed-off-by: Alex Zhou <alex.zhou@nxp.com>
---
 drivers/bluetooth/btnxpuart.c | 202 ++++++++++++++++++++++++++++------
 1 file changed, 171 insertions(+), 31 deletions(-)

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index 00180a9ff1f2..19e393c2870a 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -210,12 +210,15 @@ struct btnxpuart_dev {
 	enum bootloader_param_change timeout_changed;
 	enum bootloader_param_change baudrate_changed;
 	bool helper_downloaded;
+	bool supply_enabled;
 
 	struct ps_data psdata;
 	struct btnxpuart_data *nxp_data;
 	struct pwrseq_desc *pwrseq;
 	struct reset_control *pdn;
 	struct hci_uart hu;
+	/* Only used for non-M.2 devices powered through HCI open/close. */
+	struct regulator *supply;
 };
 
 #define NXP_V1_FW_REQ_PKT	0xa5
@@ -756,7 +759,9 @@ static int nxp_download_firmware(struct hci_dev *hdev)
 	/* Wait till FW is downloaded */
 	err = wait_event_interruptible_timeout(nxpdev->fw_dnld_done_wait_q,
 					       !test_bit(BTNXPUART_FW_DOWNLOADING,
-							 &nxpdev->tx_state),
+							 &nxpdev->tx_state) ||
+					       test_bit(BTNXPUART_FW_DOWNLOAD_ABORT,
+							&nxpdev->tx_state),
 					       msecs_to_jiffies(60000));
 
 	if (nxpdev->fw && strlen(nxpdev->fw_name)) {
@@ -776,6 +781,9 @@ static int nxp_download_firmware(struct hci_dev *hdev)
 		return -EINTR;
 	}
 
+	if (err < 0)
+		return err;
+
 	serdev_device_set_flow_control(nxpdev->serdev, true);
 
 	/* Allow the downloaded FW to initialize */
@@ -890,6 +898,73 @@ static bool fw_dump_in_progress(struct btnxpuart_dev *nxpdev)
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
+static bool btnxpuart_has_power_control(struct btnxpuart_dev *nxpdev)
+{
+	return nxpdev->pwrseq || nxpdev->supply;
+}
+
+static int btnxpuart_power_on(struct btnxpuart_dev *nxpdev)
+{
+	int err;
+
+	if (!nxpdev->pwrseq)
+		return btnxpuart_enable_supply(nxpdev);
+
+	err = pwrseq_enable(nxpdev->pwrseq);
+	if (err)
+		bt_dev_err(nxpdev->hdev, "Failed to enable UART power sequence: %d", err);
+
+	return err;
+}
+
+static int btnxpuart_power_off(struct btnxpuart_dev *nxpdev)
+{
+	int err;
+
+	if (!nxpdev->pwrseq)
+		return btnxpuart_disable_supply(nxpdev);
+
+	err = pwrseq_disable(nxpdev->pwrseq);
+	if (err)
+		bt_dev_err(nxpdev->hdev, "Failed to disable UART power sequence: %d", err);
+
+	return err;
+}
+
 static bool process_boot_signature(struct btnxpuart_dev *nxpdev)
 {
 	if (test_bit(BTNXPUART_CHECK_BOOT_SIGNATURE, &nxpdev->tx_state)) {
@@ -1319,6 +1394,8 @@ static int nxp_set_baudrate_cmd(struct hci_dev *hdev, void *data)
 
 static int nxp_check_boot_sign(struct btnxpuart_dev *nxpdev)
 {
+	int err;
+
 	serdev_device_set_baudrate(nxpdev->serdev, HCI_NXP_PRI_BAUDRATE);
 	if (ind_reset_in_progress(nxpdev))
 		serdev_device_set_flow_control(nxpdev->serdev, false);
@@ -1326,10 +1403,17 @@ static int nxp_check_boot_sign(struct btnxpuart_dev *nxpdev)
 		serdev_device_set_flow_control(nxpdev->serdev, true);
 	set_bit(BTNXPUART_CHECK_BOOT_SIGNATURE, &nxpdev->tx_state);
 
-	return wait_event_interruptible_timeout(nxpdev->check_boot_sign_wait_q,
-					       !test_bit(BTNXPUART_CHECK_BOOT_SIGNATURE,
-							 &nxpdev->tx_state),
-					       msecs_to_jiffies(1000));
+	err = wait_event_interruptible_timeout(nxpdev->check_boot_sign_wait_q,
+					      !test_bit(BTNXPUART_CHECK_BOOT_SIGNATURE,
+							&nxpdev->tx_state) ||
+					      test_bit(BTNXPUART_FW_DOWNLOAD_ABORT,
+						       &nxpdev->tx_state),
+					      msecs_to_jiffies(1000));
+	clear_bit(BTNXPUART_CHECK_BOOT_SIGNATURE, &nxpdev->tx_state);
+	if (test_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state))
+		return -EINTR;
+
+	return err;
 }
 
 static int nxp_set_ind_reset(struct hci_dev *hdev, void *data)
@@ -1453,14 +1537,20 @@ static int nxp_setup(struct hci_dev *hdev)
 	char *envp[] = {device_string, event_string, NULL};
 	int err = 0;
 
-	if (nxp_check_boot_sign(nxpdev)) {
+	err = nxp_check_boot_sign(nxpdev);
+	if (err < 0)
+		return err;
+	if (err) {
 		bt_dev_dbg(hdev, "Need FW Download.");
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
@@ -1469,9 +1559,6 @@ static int nxp_setup(struct hci_dev *hdev)
 		   event_string);
 	kobject_uevent_env(&serdev->dev.kobj, KOBJ_CHANGE, envp);
 
-	serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_init_baudrate);
-	nxpdev->current_baudrate = nxpdev->fw_init_baudrate;
-
 	ps_init(hdev);
 
 	if (test_and_clear_bit(BTNXPUART_IR_IN_PROGRESS, &nxpdev->tx_state))
@@ -1701,21 +1788,53 @@ static void btnxpuart_tx_work(struct work_struct *work)
 static int btnxpuart_open(struct hci_dev *hdev)
 {
 	struct btnxpuart_dev *nxpdev = hci_get_drvdata(hdev);
-	int err = 0;
+	int err;
+
+	if (test_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state))
+		return -ENODEV;
 
 	err = serdev_device_open(nxpdev->serdev);
 	if (err) {
 		bt_dev_err(hdev, "Unable to open UART device %s",
 			   dev_name(&nxpdev->serdev->dev));
-	} else {
-		set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
+		return err;
 	}
+	set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
+
+	if (!btnxpuart_has_power_control(nxpdev))
+		return 0;
+
+	set_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
+	err = btnxpuart_power_on(nxpdev);
+	if (err)
+		goto close_serdev;
+
+	err = reset_control_deassert(nxpdev->pdn);
+	if (!err)
+		return 0;
+
+	bt_dev_err(hdev, "Failed to deassert PDn: %d", err);
+	btnxpuart_power_off(nxpdev);
+close_serdev:
+	clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
+	serdev_device_close(nxpdev->serdev);
+	clear_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
 	return err;
 }
 
 static int btnxpuart_close(struct hci_dev *hdev)
 {
 	struct btnxpuart_dev *nxpdev = hci_get_drvdata(hdev);
+	struct ps_data *psdata = &nxpdev->psdata;
+	bool power_control = btnxpuart_has_power_control(nxpdev);
+	int err;
+
+	if (power_control) {
+		disable_work_sync(&psdata->work);
+		ps_control(hdev, PS_STATE_AWAKE);
+		cancel_work_sync(&nxpdev->tx_work);
+		clear_bit(BTNXPUART_TX_STATE_ACTIVE, &nxpdev->tx_state);
+	}
 
 	serdev_device_close(nxpdev->serdev);
 	skb_queue_purge(&nxpdev->txq);
@@ -1724,7 +1843,18 @@ static int btnxpuart_close(struct hci_dev *hdev)
 		nxpdev->rx_skb = NULL;
 	}
 	clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
-	return 0;
+	if (!power_control)
+		return 0;
+
+	timer_delete_sync(&psdata->ps_timer);
+	psdata->cur_psmode = PS_MODE_DISABLE;
+	enable_work(&psdata->work);
+	clear_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
+
+	err = reset_control_assert(nxpdev->pdn);
+	if (err)
+		bt_dev_err(hdev, "Failed to assert PDn: %d", err);
+	return btnxpuart_power_off(nxpdev) ?: err;
 }
 
 static int btnxpuart_flush(struct hci_dev *hdev)
@@ -1868,6 +1998,7 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 				 &nxpdev->fw_init_baudrate);
 	if (!nxpdev->fw_init_baudrate)
 		nxpdev->fw_init_baudrate = FW_INIT_BAUDRATE;
+	nxpdev->current_baudrate = nxpdev->fw_init_baudrate;
 
 	device_property_read_u32(&nxpdev->serdev->dev, "max-speed",
 				 &nxpdev->secondary_baudrate);
@@ -1888,12 +2019,6 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	if (IS_ERR(nxpdev->pdn))
 		return PTR_ERR(nxpdev->pdn);
 
-	err = devm_regulator_get_enable(&serdev->dev, "vcc");
-	if (err) {
-		dev_err(&serdev->dev, "Failed to enable vcc regulator\n");
-		return err;
-	}
-
 	if (nxp_m2_connector_is_available(&serdev->ctrl->dev)) {
 		struct pwrseq_desc *pwrseq;
 
@@ -1902,10 +2027,17 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 			return dev_err_probe(&serdev->dev, PTR_ERR(pwrseq),
 					     "failed to get pwrseq\n");
 
+		/* The connector sequencer owns the M.2 supply rails. */
 		nxpdev->pwrseq = pwrseq;
-		err = pwrseq_enable(pwrseq);
-		if (err)
-			goto err_pwrseq_put;
+	} else {
+		nxpdev->supply = devm_regulator_get_optional(&serdev->dev, "vcc");
+		if (IS_ERR(nxpdev->supply)) {
+			err = PTR_ERR(nxpdev->supply);
+			if (err != -ENODEV)
+				return dev_err_probe(&serdev->dev, err,
+						     "Failed to get vcc regulator\n");
+			nxpdev->supply = NULL;
+		}
 	}
 
 	/* Initialize and register HCI device */
@@ -1916,7 +2048,8 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 		goto err_pwrseq_put;
 	}
 
-	reset_control_deassert(nxpdev->pdn);
+	if (!btnxpuart_has_power_control(nxpdev))
+		reset_control_deassert(nxpdev->pdn);
 
 	nxpdev->hdev = hdev;
 	nxpdev->hu.hdev = hdev;
@@ -1944,6 +2077,9 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	if (bacmp(&ba, BDADDR_ANY))
 		hci_set_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
 
+	if (btnxpuart_has_power_control(nxpdev))
+		hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
+
 	err = ps_setup(hdev);
 	if (err)
 		goto probe_fail;
@@ -1961,7 +2097,8 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	return 0;
 
 probe_fail:
-	reset_control_assert(nxpdev->pdn);
+	if (!btnxpuart_has_power_control(nxpdev))
+		reset_control_assert(nxpdev->pdn);
 	hci_free_dev(hdev);
 err_pwrseq_put:
 	if (nxpdev->pwrseq)
@@ -1974,12 +2111,12 @@ static void nxp_serdev_remove(struct serdev_device *serdev)
 	struct btnxpuart_dev *nxpdev = serdev_device_get_drvdata(serdev);
 	struct hci_dev *hdev = nxpdev->hdev;
 
-	if (is_fw_downloading(nxpdev)) {
-		set_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state);
-		clear_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
-		wake_up_interruptible(&nxpdev->check_boot_sign_wait_q);
-		wake_up_interruptible(&nxpdev->fw_dnld_done_wait_q);
-	} else {
+	set_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state);
+	wake_up_interruptible(&nxpdev->check_boot_sign_wait_q);
+	wake_up_interruptible(&nxpdev->fw_dnld_done_wait_q);
+
+	if (!is_fw_downloading(nxpdev) &&
+	    test_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state)) {
 		/* Restore FW baudrate to fw_init_baudrate if changed.
 		 * This will ensure FW baudrate is in sync with
 		 * driver baudrate in case this driver is re-inserted.
@@ -1992,9 +2129,12 @@ static void nxp_serdev_remove(struct serdev_device *serdev)
 
 	hci_unregister_dev(hdev);
 	ps_cleanup(nxpdev);
-	reset_control_assert(nxpdev->pdn);
 	if (nxpdev->pwrseq)
 		pwrseq_put(nxpdev->pwrseq);
+	else if (nxpdev->supply)
+		btnxpuart_disable_supply(nxpdev);
+	else
+		reset_control_assert(nxpdev->pdn);
 	hci_free_dev(hdev);
 }
 
-- 
2.34.1

