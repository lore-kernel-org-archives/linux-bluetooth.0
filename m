Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796118531;
	b=bsY7AhNmBdWF5AtROZWFORihfAFNObr0fTr3dF+DG0jAEABfJnZmY5Ahu1xf2dJATtGX
	 SRIhhbZleJS2qJHQVtvM0wCy5N1uZcWWOQ9FlX83yB9xD6kLj1qgMqrE3DOGSsBvXb/KF
	 Ds3orzJaB1JOIl3GSLuAIrCsFsYTaSyTmY/5ER4N0umhmlafgpbZAWAkMAbaI/kxWY/w8
	 3gGIiGE4Kzjbd+sjawXM8GE+71Ptsrfp4cjBXPRwCy18LNC78mtcbnq9KnlG8lS7U5h2K
	 p45qhjJWAMFzhtXJ/GRZGwoQffsQqyeLaOHFuw2iYgRNhF5CWp/HJlskqtfVnWl7x0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118531;
	h=DMARC-Filter:Received:Received:Message-ID:Date:User-Agent:From:
	 Subject:To:Cc:Content-Language:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BHOCdbVb289qWpzZ48umDZQOtnP8oFuh/hU6r0jz6Zo=;
	b=Gz5rZ4Px7cog/i59t5uVK78uIZ0c6yke3giUBOX4qzbRMnWRvw3ZvnzrAhDiv/ifTf4a
	 Q1xXovBGj7tuf75w/zRgEmfVWmLjt3iOFOJ9npO6/vQXHWEJep+7mtwb3uL01eXb9+B6o
	 aSsqK2w5WSE30qn4A1/04NfbrgMSysZYVmT7GHWdQhF316Z85znkW+Z7WE1vWjyaZ389h
	 zKbAG8yAUN+81N+Rg60nf62rZGswN4rxp9uHs9wAKxqYWVCtrSQN/JUIx/aK36qf/lD60
	 pOMs45MwxzF+nYJY87IB5yJ6AyWrJ4FbDjL2pdd9et84M2y/8BjGwX/boA6p9l9YstQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=jwillmer.de;
	spf=pass smtp.mailfrom=jwillmer.de;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.14
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012014.outbound.protection.outlook.com [52.103.32.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48678606A337
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 09:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48678606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jwillmer.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jwillmer.de
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AitxwvVn8/vSTGcpWKSy6T8Yr5VtojPD8p0HdK0JjL8gu7QYzOHt4doWLZ2jaOH0ETW/uEoq+PYhpdGWhpKWo5ZSdcma7Y1ro/lvzllDHtSKtTAq1qGJ2w5lbzbccE+KwFVHQlC7vzj1uSuctIbBLfT90nAX5pZfQU/IcrN4elwC5DZdXA/XIJ+62nUcip7UoeENziXPHqrgcGq0ZQfNkfWg3fq/6w29scnx58XorSQRY7a/j8xF7jBp8KsGExoX1oeQP/IeC8tTUhRI1GwDhAoB7dMoqcW5mCSKcTaGsuTPMOP2QMMpsZ4U54zHYsC+RVikotGVatc93mUAhL11jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BHOCdbVb289qWpzZ48umDZQOtnP8oFuh/hU6r0jz6Zo=;
 b=jFFczbtKSmjDELSWejLOoLB5JzO6dx8cwTCVQqwssXT1d83vrdCBP9v2nRK2nI3Mu+dVkHQIxTuIqR2nT5EcO2auJbJXlZH7kxGh9dKBC1/nooueAj6qf5DSFDx6NCEOOGiXGVMrubWECCnUx3cmDvacw0zDYlNsTBExhiaHg8K3s69zR+6lE+p1o345RLGhSmuNoqIjLfpRD49v8L+sycmYAqNhq4zWH5O4ciNjLfm8WMjmoKFwv8PXEnGz1WavAPED5NvzSCF1GnlY765Ih1Kpegoqq2yzmZq39F6ivzW19vgNHkgnjhD96EPF81fiZSd/fEedNJ8aflM/E72ASA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from VE1PR08MB5247.eurprd08.prod.outlook.com (2603:10a6:803:10d::16)
 by VI3PR08MB235487.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 09:48:44 +0000
Received: from VE1PR08MB5247.eurprd08.prod.outlook.com
 ([fe80::c16c:8c20:cce6:13fc]) by VE1PR08MB5247.eurprd08.prod.outlook.com
 ([fe80::c16c:8c20:cce6:13fc%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:48:44 +0000
Message-ID:
 <VE1PR08MB5247CF05F85E7D0016A29353D54D2@VE1PR08MB5247.eurprd08.prod.outlook.com>
Date: Tue, 1 Dec 2026 10:48:43 +0100
User-Agent: Betterbird (Linux)
From: Jens Willmer <info@jwillmer.de>
Subject: [PATCH v2] Bluetooth: hci_sysfs: Wait for setup to finish before
 system sleep
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org, luiz.dentz@gmail.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0272.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::13) To VE1PR08MB5247.eurprd08.prod.outlook.com
 (2603:10a6:803:10d::16)
X-Microsoft-Original-Message-ID:
 <403f7db5-ed66-405b-9c46-d5160ac4e8d8@jwillmer.de>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: VE1PR08MB5247:EE_|VI3PR08MB235487:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc7cc73e-0210-4105-88d7-08f25ca41f9e
request-id: d30c7363-10ac-4353-5358-08df4f9049c3
X-MS-Office365-Filtering-Correlation-Id: d30c7363-10ac-4353-5358-08df4f9049c3
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|6090799003|5062599005|15080799012|24021099003|51005399006|5072599009|25010399006|41001999006|23021999003|1602099012|10035399007|40105399003|56899033|440099028|3412199025|4302099013;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?QWF1SStHODdpWUxucFFRS09XYURzWGFZS25vcEVyYkE2L1paZDhaVEphUEpk?=
 =?utf-8?B?anpCc2doRlpBOXo4M1c2NmdwWGtXdkNWMFF2eDhqMlRpOG5lRDlRNC9kTEVU?=
 =?utf-8?B?eG5RNkh1MStKZE9OQXdsVERwZWZNdGpNS2kzckRmUm5ldUJqSzlhL2lMS0pV?=
 =?utf-8?B?eWF3RWREQ0RQeTJuNWRlQVZDbHVSei9OTjNGMUNCLzJRTkhZb3p1S0JRK2Zw?=
 =?utf-8?B?UTI0c0F2TVd0bkZTV2xralZIcldCUmxRNUY1SXk5MWNKVUxxSXJPcVN0OHA1?=
 =?utf-8?B?VWpwc2o5YlM2dHpqK3IzaWNGR0U1M0VyNFVHZnVtVFF5bDZGZGEyTlgzaDRO?=
 =?utf-8?B?anFhRm1rTng5WGpiRVR0eUVPSGR5cGJabkNyc1REZURWZkMzRHVSN1RvUmJB?=
 =?utf-8?B?cG90dlJvYmhxSkZnT0U2MDlBM0h2c2JLZUpNUHBxS2MvVUR1cjB3c0Q2WFd6?=
 =?utf-8?B?dy9RRHFrRVpQTUg1a2JuS2RESEpYcVh1U0EwanN0QjdMZ2YvY3pUK3hiQlpV?=
 =?utf-8?B?eG9INTNXOUl4UlY1UWcxT29VOHExdlArTC9rZ1FsTWhrQTJSZ0ZTTDlJTkpz?=
 =?utf-8?B?ZDdiSCtGNG5WcXBXRG1BQ25KOUNyZ2VuVmNTSWlIUVlDOXpmY3BKWFdwaWFB?=
 =?utf-8?B?N0VPbElyODNIMTNHMjk3RFFMK3lUWm9pMTRmTkRWUUdybkN3cnY1bHZwbW1v?=
 =?utf-8?B?MmtRU2E4QjVvNEVsQnBNUkpMOTFnSXBpYllxT0Mxc1VkU05QYktNQzhqSFM1?=
 =?utf-8?B?alBISVZDUzJ2MktWaC9pYzdQQ1ZuK2ZCMndNUmtTYXdncG5TT0tpNkt6bERk?=
 =?utf-8?B?RHJqa3JnUlhJNGhVU0t5Y1lEdHYwR0Z1elB1ckRvUWZWM3I0eWxjUjhTTVhl?=
 =?utf-8?B?bnZaelpRQzg4c28yYzE3OThtRm9HRWlaVFVkTURjU3owak0vT1YrWHgySUlD?=
 =?utf-8?B?MFZwTGJ1SjdoOXZ3MUx0elNpWWEzWkNCbWprZXowaVlPTHYvOXU5OEdteE9W?=
 =?utf-8?B?a3BNSitwL1NKQ2djS2ZSNnVmRzc2bUlqUHZDQkExSzFKaGwzL09yd1E3V0Rl?=
 =?utf-8?B?S0FFZjN1cGU4cDgrSHRRWnZrdWkxRWlZZWR5UnFvUWxXWEQ0bm9QbWhiM1N2?=
 =?utf-8?B?ME9nTFlGd1AwakdGUXIwK0k4bk56dkswWW03ZkZIK2IxdE5nUnZMNEhCTnlk?=
 =?utf-8?B?Nzg4TUEzandpZER4YU5Qdnp1dVRsTGljcG1qTVJDWDRRYWwzMkNsM2pST3py?=
 =?utf-8?B?TVFDd3N3TzNBTStvWnRZZ2tSLzhkR2Z2eThhNUZQbXBwRjdmQzhsczBHSDNR?=
 =?utf-8?B?VEJRaW1jNHpDbXFqUE1SaVR1Q3ZyWTJVaFJhUWtiRHJmV2VBVFpnVjVkOTF3?=
 =?utf-8?B?UThtNitGV2JXTEZOSy90bTl1OGZONlFyMGkzZ3FtcjR1d3V1ODhwalM3ZVJT?=
 =?utf-8?Q?YW0PkoDb?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aVI1cm52RzBLY0x2eHIwemprN0FtbldCZlNiRlVldmFUVkZuZmpVdEpZSTly?=
 =?utf-8?B?QXRmVFJsc1dEenF2WllDazNZanFhUlgvNEpCSVlDOUFVbVNiNm5DOWpNSEg1?=
 =?utf-8?B?VWxkK05jdVI0VktYZDhlRkZ5cGVOanJzVEppenMwTUlXVklVYXRlTWJ3aHB0?=
 =?utf-8?B?cjZXZEN1YkgyNHo4dXFZQy9wSDZJNjNtTXJtckZqakVpN29QbkpZT01ra0Vh?=
 =?utf-8?B?UkhFYllLVm9jSy9LZjlqeG5XRHBCUmhJTWhTQkFpa0pYWlhCRkVHRTN4eDZo?=
 =?utf-8?B?dUpKZmpMRU1Zd1k3SmJXZWxTNmRyS3BoNTZxVGJaR1RFRU16OXhRalE3Y2hH?=
 =?utf-8?B?aXd2bDJSNFNEVyt3WU9FamtXS2tPcWRZajFtRW5qWEdLVUtLK2trcTBvUnVx?=
 =?utf-8?B?N1hhOHRPUXJaYjlrckpYL3YvclY5VTlCZjZETEQ2ZHVnUytteHNRWGl0dDZM?=
 =?utf-8?B?NXJ5U1RzTUpBOFN3WEp0Q3Z2N2t1d2FJSzZOdW1LZVI4MHM5UzJXbnlRV2tO?=
 =?utf-8?B?WWVwVG03T0FJLzZlbFJ0a3FmNW04ZFhlMmIwcEF5dm5ja2Y5bVBtSGFrVmJn?=
 =?utf-8?B?T09wN1BmeGM4eWpPYXY2QmV4Nno2R0dsZi91WGkrZmFGcVVmV3hrMFhweVlH?=
 =?utf-8?B?WTM4UmhPY1Y0dGFEZ1c3Ri9ZTGVxVE1pR0RsUng1K0IvbUNBazJHYmMzTVJk?=
 =?utf-8?B?NUVKaDQ2RXVzc3NVZnFyRlVxUDQ1TnluNlNicENqQXI1eE1mYXVqV00ySU4y?=
 =?utf-8?B?c05WQzdseTU0UjJnenlqdXAzQWtMWlB4dFFFVEhWQlJWVmZBRGh3NldXYWE1?=
 =?utf-8?B?NmNPTlpudkkzQkNXdENuYXA2TjJxNmNvN3RuV0IvaU13Tm9xdFJTWUFzYmJM?=
 =?utf-8?B?T21yWDNDTXVycHlINi9lVzV1REN5MDlEby96MWpHNFFFRHF2eC9VdEd0SmdP?=
 =?utf-8?B?b0NwdGdZWlNOa0tRT1FkRnN3V0JEdnpFWW1jbmJQWnE5cG5MejB5VVExK0Vh?=
 =?utf-8?B?N1VuQkl4bXdWTkN4eGRjYThxaVVGTXJCd2Z3c21BSDFlOXFtV3YrKzVMcVlo?=
 =?utf-8?B?ZG9EYlRFZ05kUnA2MVpMOWNBWFNiMHIyVUQxb0NyV1kwRnpBc0d2SGM3elRm?=
 =?utf-8?B?bGpyb1EyNFhnK3c2QVVPSGtrenN0YkNpSzJBVVdFQlRldGI3ZHJFamdBdEQz?=
 =?utf-8?B?WU81NnB0c3VVQmswenUzY0FTL2p2R3VWSXVsQnRQa08xaXZMLzE3THBJRUhO?=
 =?utf-8?B?dU5JZmRUZDdtZ2ZVY2g2VS93NUhwQ1J0b1I5M2E1N013Vk9KdU1Xb1Y1eG1m?=
 =?utf-8?B?RGdJeUp1UlBYeUpwbkpZUGdlVUZRUzg3RzRtWnlGQktvbzVXRk0vbTBab2Uw?=
 =?utf-8?B?dmtsVlRUQndSZ2d0RlVyNGpEU1pCNkx4cjIxamhZd29wUEdLQnpKNkpNaWFi?=
 =?utf-8?B?MGFYZzFCRWxZdjJDOTRhTU15a1cyL2FLaXQwYUpXVDVxZTJuUiticmNpblN1?=
 =?utf-8?B?cWJrRVVCT0dWcXgvWHhBd29oMWJUeHhNaitNbVZxUlJpOFhkdmlFczVVK3F4?=
 =?utf-8?B?VERWM1ZxL0UzMWgrNTEzK2lkY2ovL3RINE9KUHhuSWd2VEI4NGpRMEVQYnR5?=
 =?utf-8?B?L0l1V1NDK0JKK2RzVzFkdzF1SXR1VVd2eWJxT0ZQNnY3dzVMVE1GK0lFc0JG?=
 =?utf-8?B?Wm9pbTJpd1N3TEhydEt5bzk2VUZVWCtWRzAxSDdBcXBnUmk2eEdRcXV0djdi?=
 =?utf-8?B?TG4yNUM3VHV6MnI4TjF1UVNmSHlmc3pOMUY2QmZuVkJXQjZ1WHY1N1pFRUhy?=
 =?utf-8?Q?MVG34sHovwxU2Th3iE6H6eEbUCN1+PfDof284=3D?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-fbb9b.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d30c7363-10ac-4353-5358-08df4f9049c3
X-MS-Exchange-CrossTenant-AuthSource: VE1PR08MB5247.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:48:44.5621
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB235487

The driver setup runs in hci_power_on() before the device is powered.
hci_suspend_dev() returns early for a device that is not powered, so
nothing waits for a setup in flight when the system goes to sleep, and
the driver aborts it in its suspend callback.

For a Realtek USB controller this can leave the controller unusable
until it is power cycled. It loses its firmware in system sleep, so
when wakeup is not enabled btusb sets reset_resume, is probed again on
resume and downloads the firmware from hci_power_on(). On an RTL8852CU
(0bda:0852) this takes about two seconds. If the system goes to sleep
again during that time, for example when systemd's
suspend-then-hibernate fails to hibernate and suspends again right
away, btusb_suspend() kills the pending command:

  PM: suspend exit
  PM: suspend entry (deep)
  Bluetooth: hci0: RTL: download fw command failed (-2)

After resume from S3 the controller kept the partial download and a
USB reset did not clear it. Every command timed out, and the device was
reset and probed in a loop until it was power cycled:

  Bluetooth: hci0: command 0xfc20 tx timeout
  Bluetooth: hci0: Resetting usb device.
  Bluetooth: hci1: command 0xfc61 tx timeout
  Bluetooth: hci1: RTL: Failed to generate devcoredump

Give the hci device a ->prepare PM callback that, for a device that is
not up, waits for the work queued on hdev->req_workqueue so far.
dpm_prepare() runs after user space is frozen and after it has waited
for and blocked device probing, and before any device is suspended.
This covers the setup run from hdev->power_on, including that of a
controller probed again during the transition, and a setup that
HCI_QUIRK_NON_PERSISTENT_SETUP repeats from hdev->cmd_sync_work.

The wait is bounded to 10 seconds, after which the transition goes on
as before. A setup can depend on kernel threads, which are already
frozen at this point on suspend, for example when it reads its firmware
from a file system that completes reads on a freezable workqueue, and a
controller that does not respond can make a setup take longer. Neither
should hang or prevent system sleep. Without work in flight the wait
returns at once.

Fixes: 04b8c8143d46 ("Bluetooth: btusb: fix Realtek suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Jens Willmer <info@jwillmer.de>
---

Notes:
    Changes in v2:
    - The wait moved from a new PM notifier in btusb to a ->prepare PM
      callback of the hci device. It runs after user space is frozen and
      device probing is blocked, so work queued after the old notifier
      (hibernation thaw, a device probed during the transition, mgmt) is
      waited for as well, and so is a setup that
      HCI_QUIRK_NON_PERSISTENT_SETUP repeats from cmd_sync_work, which runs
      on the same workqueue. This answers the netdev Sashiko findings.
    - The wait is bounded (10 s); when it expires the transition goes on
      as without the wait, so a setup that cannot progress while kernel
      threads are frozen, or a controller that does not respond, cannot
      hang or prevent system sleep. Devices that are up are not waited for.
    - Commit message rewritten for the new place of the wait.

    v1: https://lore.kernel.org/linux-bluetooth/VE1PR08MB5247BE2C05F27B1A2675FA25D5712@VE1PR08MB5247.eurprd08.prod.outlook.com/

    Not covered: a Hardware Error event that arrives after the wait queues
    error_reset, which reopens the device and, with
    HCI_QUIRK_NON_PERSISTENT_SETUP, runs the setup again. The same is true
    without this patch. With uswsusp, SNAPSHOT_POWER_OFF does not require
    frozen tasks, so user space can still queue work there.

    A setup that completes during the wait leaves the device up with
    HCI_AUTO_OFF set, so hdev->power_off runs 2 s later, possibly while the
    transport is suspending; after a reset_resume the device is unbound on
    resume anyway. Waits for several controllers add up, one after another.

    On the review's suggestion to wait in btusb_suspend() instead: at that
    point other devices, including the disk the firmware is read from, may
    already be suspended, which can stall the suspend; in the prepare phase
    no device is suspended yet. An error from a USB interface suspend
    callback also does not stop system suspend.

    On the locking report from sashiko.dev for v1: this version registers no
    notifier and does not wait under the PM notifier chain. The wait runs
    under the device lock of the hci device, which the PM core holds for
    ->prepare. No work on req_workqueue takes that lock or unregisters the
    device, so the work waited for does not depend on it. A concurrent
    hci_unregister_dev() disables hdev->power_on and then blocks in
    device_del() until the wait has ended.
    Lockdep does not validate device locks (novalidate class), so the
    lockdep run below does not cover this; the argument rests on reading
    the code.

    Testing:

    1) This patch on bluetooth-next (f57f78086ab5), i386, btusb built in,
    CONFIG_PROVE_LOCKING=y, in a QEMU/KVM guest with the RTL8852CU
    (0bda:0852) passed through from the host to an emulated xHCI
    controller. /sys/power/pm_test set to "devices", so the devices are
    suspended and resumed but the controller keeps its power. The kernel
    is unchanged apart from the patch; kprobes give the times. btusb sets
    reset_resume, and the emulated xHCI also reports a reset on resume, so
    btusb is probed again after each resume and downloads the firmware.
    A second suspend was started about 0.2 s after the first one
    returned, three times. Each time ->prepare waited 1.94 s for the
    setup, the download completed and the controller came up afterwards:

      [   23.190288] Bluetooth: hci0: RTL: cfg_sz 6, total sz 71983
      [   23.194064] PM: suspend entry (deep)
      [   23.210417] Freezing remaining freezable tasks completed
      [   23.214579] bt_host_prepare_enter
      [   24.983204] Bluetooth: hci0: RTL: fw version 0x040d7225
      [   25.156506] hci_power_on_exit
      [   25.157635] bt_host_prepare_exit ret=0x0
      [   25.164565] btusb_suspend_enter

    With the controller up and idle ->prepare returned within 1 ms. No
    lockdep report and no warning in the run.

    The same test with the same tree and config without the patch:

      [   23.186671] Bluetooth: hci0: RTL: cfg_sz 6, total sz 71983
      [   23.191414] PM: suspend entry (deep)
      [   23.208155] Freezing remaining freezable tasks completed
      [   23.217676] btusb_suspend_enter
      [   23.219678] Bluetooth: hci0: RTL: download fw command failed (-2)
      [   29.312178] PM: suspend exit
      [   31.311629] Bluetooth: hci0: command 0xfc61 tx timeout
      [   31.311664] Bluetooth: hci0: RTL: Failed to generate devcoredump
      [   31.311679] Bluetooth: hci0: Resetting usb device.

    The last three lines repeated until the run ended 30 s later. Given
    back to the host afterwards, the controller did not come up there
    either until the machine was powered off.

    2) The same kernel with hci_vhci instead of the real controller, same
    guest setup. Five cycles as in 1) with hci_power_on() in flight (an
    HCI reset that times out; three "mem", one "disk") or with no work:
    ->prepare waited 1.8 s, or 2 ms without work. Timeout path, with a
    command queued on cmd_sync_work that keeps the workqueue busy for
    about 20 s: after 10.4 s "setup still running after 10000 ms,
    suspending anyway", the transition completed, and the next cycle
    waited for the rest of that work (5.9 s). Two runs, no lockdep report,
    no warning, no hung task. Not exercised: a barrier still queued from a
    timed out wait when the next wait starts; in the run it had been
    cancelled.

    Not tested with this version: a real system sleep (suspend to RAM,
    suspend-to-idle, hibernation with image and power off), the restore
    path, CONFIG_DPM_WATCHDOG, and controllers other than the RTL8852CU.
    An earlier version of this patch, with an unbounded flush in
    ->prepare, was run on kernel 7.2.15 with two RTC-woken suspend-to-idle
    cycles back to back and waited in the same way. That the controller
    stays unusable until it is power cycled was seen after S3 with the
    unpatched kernel and in the v1 tests, and after the control run in 1).

    Tool use: the analysis of the logs, the patch and this text were
    written with the AI assistant Claude (Anthropic), working from my
    problem report and logs on my machine. I reviewed the change and ran
    the tests above on my hardware.

 include/net/bluetooth/hci_core.h |  2 ++
 net/bluetooth/hci_sysfs.c        | 56 ++++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 4aa0b49ae..dabfe09d2 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -511,6 +511,8 @@ struct hci_dev {
 
 	struct work_struct	power_on;
 	struct delayed_work	power_off;
+	struct work_struct	pm_barrier;
+	struct completion	pm_barrier_done;
 	struct work_struct	error_reset;
 	struct work_struct	cmd_sync_work;
 	struct list_head	cmd_sync_work_list;
diff --git a/net/bluetooth/hci_sysfs.c b/net/bluetooth/hci_sysfs.c
index c2065abf7..f59e72233 100644
--- a/net/bluetooth/hci_sysfs.c
+++ b/net/bluetooth/hci_sysfs.c
@@ -123,10 +123,63 @@ static struct attribute *bt_host_attrs[] = {
 };
 ATTRIBUTE_GROUPS(bt_host);
 
+/* Upper bound for the wait in bt_host_prepare(). A setup normally ends
+ * within a few seconds.
+ */
+#define BT_HOST_PREPARE_TIMEOUT_MS	10000
+
+static void bt_host_pm_barrier(struct work_struct *work)
+{
+	struct hci_dev *hdev = container_of(work, struct hci_dev, pm_barrier);
+
+	complete(&hdev->pm_barrier_done);
+}
+
+static int bt_host_prepare(struct device *dev)
+{
+	struct hci_dev *hdev = to_hci_dev(dev);
+	unsigned long timeout = msecs_to_jiffies(BT_HOST_PREPARE_TIMEOUT_MS);
+
+	/* The driver setup (e.g. a firmware download) runs from
+	 * hdev->req_workqueue before the device is up, so hci_suspend_dev()
+	 * does not wait for it and the driver aborts it when it suspends.
+	 * A device that is up has no setup in flight.
+	 */
+	if (test_bit(HCI_UP, &hdev->flags))
+		return 0;
+
+	/* User space is frozen and probing is blocked here, so wait for
+	 * the work queued so far. The workqueue is ordered, so the barrier
+	 * runs after it. A barrier left from an earlier timed out wait is
+	 * retired first, so that it cannot end this wait.
+	 *
+	 * The wait is bounded: kernel threads may be frozen already and a
+	 * setup can depend on them (e.g. a firmware read from a file system
+	 * that completes reads on a freezable workqueue), or a controller
+	 * may not respond. Then go on as without the wait.
+	 */
+	cancel_work_sync(&hdev->pm_barrier);
+	reinit_completion(&hdev->pm_barrier_done);
+	queue_work(hdev->req_workqueue, &hdev->pm_barrier);
+
+	if (!wait_for_completion_timeout(&hdev->pm_barrier_done, timeout)) {
+		cancel_work(&hdev->pm_barrier);
+		bt_dev_warn(hdev, "setup still running after %u ms, suspending anyway",
+			    BT_HOST_PREPARE_TIMEOUT_MS);
+	}
+
+	return 0;
+}
+
+static const struct dev_pm_ops bt_host_pm_ops = {
+	.prepare = pm_sleep_ptr(bt_host_prepare),
+};
+
 static const struct device_type bt_host = {
 	.name    = "host",
 	.release = bt_host_release,
 	.groups = bt_host_groups,
+	.pm = pm_sleep_ptr(&bt_host_pm_ops),
 };
 
 void hci_init_sysfs(struct hci_dev *hdev)
@@ -136,6 +189,9 @@ void hci_init_sysfs(struct hci_dev *hdev)
 	dev->type = &bt_host;
 	dev->class = &bt_class;
 
+	INIT_WORK(&hdev->pm_barrier, bt_host_pm_barrier);
+	init_completion(&hdev->pm_barrier_done);
+
 	__module_get(THIS_MODULE);
 	device_initialize(dev);
 }
-- 
2.43.0

