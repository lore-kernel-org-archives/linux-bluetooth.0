Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339498;
	b=4wn+Xl8ViPGW45bu9MyFamzj3QjOgzOwRdsgYYI0RjzgUo7OkYe9srrM5MBnx0713q09
	 6E/IdokFK+XFHAP2EKUyB56WTDxsXbuEPxZRzO+GCZ1mKq+naKYa57GMeykzs9VGTcOgm
	 VWJYAV2WdGI7HytUTjHbl9BFE7e8+Vs41VTOn01m7N5EiOj5Yx1AURV4jH+XpBaaCodCH
	 F0HZ0r6YbsuQIBc+2sJyzQOS7AKrjESMA8KYAMMMmi4Cj3qVHGkfV2jmlGWl9Kw4D2fom
	 UUVAFQThMfnFhyRQNm8lpJ3Lp9WYKobEEPJ2ZkRY31dlFtBlinOAcaztppm8pYDtYag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339498;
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
	bh=o398KNKG3S0qcpY8Rn9v9lKgAXOm4ReeWQNJThZ4Bd8=;
	b=VPGxSOWFqOsx5f4gNGxp7C2PleAjDvDO+UDq2nHP3sW8VX7rDbBIxKZuZ/tS4+Cts4Zl
	 jyk3ihhfba28PpvDf+hd5FGBePLPQgHcZh0u32uSCG44j68m4ChHWUvSMngwe/qC1R2H0
	 09KRflJ/znBFdZV0vejFLQb7bXvRIrpcXaFxxeiYvNn4B7r14GfK7Hsl2mMTjSfiICC+s
	 +YBPRO0jpxGLkJSaCCAVMkWSeKUkpgu+ZB02TcAKj4epyXxiJds/+HXlZDiK5+kV+kOQv
	 zD4fO1aQAb4cgJpgMODHqE7tk1PKU+2alpCHHLy9lvIYaoFbf+r55rv3+aTAnfDjwNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=jwillmer.de;
	spf=pass smtp.mailfrom=jwillmer.de;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.26
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011026.outbound.protection.outlook.com [52.103.32.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A3B606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 12:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jwillmer.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jwillmer.de
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PYTGyY3yVGqAqexyEc+bgd54wwT3Ltz+48tJHUakuVaTzHDdjYuDlzhC9cJSU4hu/zN2/iVywu+M0pcw82PN1WQjB0W3RLCseiyUq7hBoadQj0QOYxf6d6ii3PPORuPXM29r2OnFJXHy3UxkjILk+hfA2S4esOWjBCJuMD87jWenhxKbA3jYAp8qNmaZNwvqqaXFBOt7BPSWjW7IuGb9QM6HPTEfdgedLNqFagNk4Sp7UAgUd5hoM/xf1d/MJaKDsaHQhPcVInEsBsSFMMw66DcYKRASyhZWQfDETdWO0ckzLuIL0owjfDotQPbpE7e/Fl4wXmLoq/jGxY4gpB4e3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o398KNKG3S0qcpY8Rn9v9lKgAXOm4ReeWQNJThZ4Bd8=;
 b=bVGKnpSOghxYyCgTxauKt/SJ9j4Sdp8EP1i9lvWPXk0K/BMJNZ2vzxiwOc5b3MKuEYsYDOqZXfaXjJXol7qox+MbUIs9zNkS0Kdmlanuttk1JEbzhhnKUs8bm+HBa5LhgPRAHOP8a2a9OiAXCYFRRkANQX59RjpffMOkM5XyShtOGXkbYgI2QkFX2IMsYaIhGOun4aQLt3+LWWxkNg6diBI2pC+bRbuB37US6Rhfpd0EroLZV+DevlnhZLuvMJepAnL9PD1X84jDd7R2zDSuVcK3MR9yMhuB8pIqJSM7kjcsslHBidO4PP9qs99iM7/jBVpQhYJ9umrVwF4Rbp74wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from VE1PR08MB5247.eurprd08.prod.outlook.com (2603:10a6:803:10d::16)
 by PR3PR08MB5673.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:58:14 +0000
Received: from VE1PR08MB5247.eurprd08.prod.outlook.com
 ([fe80::c16c:8c20:cce6:13fc]) by VE1PR08MB5247.eurprd08.prod.outlook.com
 ([fe80::c16c:8c20:cce6:13fc%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 12:58:14 +0000
Message-ID:
 <VE1PR08MB52471EA1C8FA0BE9FB103DDBD55F2@VE1PR08MB5247.eurprd08.prod.outlook.com>
Date: Tue, 15 Dec 2026 13:58:07 +0100
User-Agent: Betterbird (Linux)
From: Jens Willmer <info@jwillmer.de>
Subject: [PATCH v3] Bluetooth: hci_sysfs: Wait for setup to finish before
 system sleep
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org, luiz.dentz@gmail.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0112.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::15) To VE1PR08MB5247.eurprd08.prod.outlook.com
 (2603:10a6:803:10d::16)
X-Microsoft-Original-Message-ID:
 <51c3e905-6e38-4584-9e37-c315d54f5cef@jwillmer.de>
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
X-MS-TrafficTypeDiagnostic: VE1PR08MB5247:EE_|PR3PR08MB5673:EE_
X-MS-PublicTrafficType: Email
client-request-id: b6858496-a2d8-4a26-b235-4691465064d8
request-id: 0eb95ea9-715f-4933-d264-08df5aab1448
X-MS-Office365-Filtering-Correlation-Id: 0eb95ea9-715f-4933-d264-08df5aab1448
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|51005399006|24021099003|19110799012|8060799015|41001999006|5072599009|12121999013|23021999003|6090799003|15080799012|5062599005|1602099012|40105399003|10035399007|56899033|440099028|4302099013|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?VmtnektjYmlrbFFqeFcvQ1YwUU1NTnVpM0V3d3hXQkJnQ1lVQkFoSm9BL05H?=
 =?utf-8?B?VVRucWNqdzlhbGVLQUhCN01tRjdUN1IwRGk5eVRQWnNDUVVMVHRXOEVvaUs5?=
 =?utf-8?B?cEN1UjREbGFZNzdLUU9TdXhrMHpDTnExNHdzZVVOYlJWVWJKczE4NzBQU1JP?=
 =?utf-8?B?UEZ3NEVFcHgwT1FhUDI5QWUwdGVXODFudjZDM2U5ZnZEdjQ1cEtBanlWUmNF?=
 =?utf-8?B?QWJZWlpSZlFJSUdhU0JLeGNubm9xZWJpK3g5TDllM1FBK0FGTGJHOEM0ZndW?=
 =?utf-8?B?aHp4T1Jqa0hKeXlCNExiNFBZL3liRTAyY3pmTmpibVQxeUJYdnhZVUZhZHA4?=
 =?utf-8?B?ajdqalZiNitjT1FrSk1USVJzanE5NnBvSlIzQzZQTnBFKzN0Y0FMMkJDMmkw?=
 =?utf-8?B?UW1oNklKb3dIZzVtMjdnQ2dMOWx6ZWxPU3FYQU5VWkgxK3BZYjBpaGhvS1p4?=
 =?utf-8?B?bWhBUjlxUFJ3ci9nMVFxeFpiS3BObnpiMXJEZ2F0bEg5SG5abmN6Q01LakFH?=
 =?utf-8?B?V3lDNFRmT1UwODlvZlo3WHptU1RlOWczaE9WZURnYkx1OEpxVVlzM2I4eTUz?=
 =?utf-8?B?Zy94R1lwZ25WbGg1bFlwWFUrT2hnaDBHTXNhUUEyM2NRbjBmQXNaOGVPanVJ?=
 =?utf-8?B?MWI2WUpKZEdLZEVtZUxkdUVzQlpLUUlTbEdUb09jT2wvQ0N2RTFIUWhKK0dX?=
 =?utf-8?B?NTBxVjBFNXhJYndZNldWS2Fpams3b0dmRC9sSW9zWFB5cWtLVnBzTk5XRWR1?=
 =?utf-8?B?azlZcVRqYlRiVVVhUTc1S01qcXZoZFNoRXRFWWVwWWpuSnEyWG96eWNNVEZt?=
 =?utf-8?B?VTY3dG0xYWlEem82WUhmUy84aGFObE9adTdPUzlleDBOd2RLbDBpREczM3pk?=
 =?utf-8?B?YzIwVy9lODFMb24xTXdUbTNFNjYzOGQrZ25oa0FYdlFPTFNXa3M0VEZaOE9h?=
 =?utf-8?B?cU9LRi92WWszZGhhNkd5aU4wZTVVVSs0N3RsVHUxS2hxMFZJWThiYkRhREpp?=
 =?utf-8?B?eFlDK2xDc0V5WisyZjlGU0RMaDJxd3VXcHVyQW1wSFl1US91ZmtCajZWV3d2?=
 =?utf-8?B?Z3BTYm5hZmQxNWJIWCtobjYxN09ON3hyUXF1T0owcUhweU95WGk5NnhFUXZO?=
 =?utf-8?B?TVlQUWN2U0JRZFZ1UHU3Tmc0bEFxMjU5Lzk0emRtcFl3V0IyRVQyc0Y2djB6?=
 =?utf-8?B?TW5UT09mS0JSb2lESFA3eXNRalFHTEZoVGlITWZzbmhXUnBtcFVwMnlVWGVK?=
 =?utf-8?B?TS8wdGRrSXg2Sk9xaUpnb3l2cWYzTkhTWm04S1FBb2JQVGg4ZWQ1amt2a1lS?=
 =?utf-8?B?M05kdFlRSzJkRlZwVE5zK0VZdURoT0h1VHJyb2xZbUhGMVR2VjkwbG5MNUFO?=
 =?utf-8?B?MHczN3M1dVlvR0RXSEpobjd3bE5LUHg2NDNnc2dyV2tQS3RMd0VDVXRQMC9Y?=
 =?utf-8?B?WmdpTlFia3IvYjBoTjk4MllEY0NlM29EM2JhMTJoWDFua0psTGJyS1pGeHVB?=
 =?utf-8?Q?59GoX8=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cThlaCtMZXQyK014b1FnMytWVXhMb0ZrMUlPazFuaDJScWxnZ3N1MzIvSUxy?=
 =?utf-8?B?ZEJFOVU5MDZWM21PNE4yWDArWWVNZmRtaUZEZzBOZElqL1V3bEszOFpNTnZU?=
 =?utf-8?B?OXMxb3JyQnYrVlFKY2VPbTJpUUEvWHJjRXVVNTRZMEk3VlMyRHVVZjhFcFpq?=
 =?utf-8?B?OFZFL2dpb0J5aWFHbkVOazk2SEFBc2o4REZtRXJZbHduV05kT1luTHVrVTJn?=
 =?utf-8?B?YU5qYWxYZDhnQm80OXllVWxFNWdiNHorK1RDdVc1M2t6TUpvNm83a094SkpS?=
 =?utf-8?B?bTQyT1A1akg0dnNyZ0xiY2JGSWFnSGloKzlXVzZLQy9GeVYyblJhS0RzSVFq?=
 =?utf-8?B?emh1T3RHUGRXaWZhYmtYT2cwSTdNNnhKTDVqOVRiVHpkd2M4K1k4MDVzVWdK?=
 =?utf-8?B?WnJpSEdzVWNmbk9YbVd3STdrdGo0OVpvNFpnUEdxeFJFemdhZFFVM0NlYmRn?=
 =?utf-8?B?ZzYwU2FwK1ZWUnk0dVBUYnFrdnh0VXBPOURuT0IzQjdxNEl2V3FrRFFzb3F6?=
 =?utf-8?B?MS9tRStyZlFlc0dJR2hRMUJRb2UzcmwyOEtBcVZqTi9MZUY5TGZzdXBGVDd6?=
 =?utf-8?B?UGRndnRyV3pQL0pNYzNFWFdsNVo0bEVMRVRBNmZkYWFQWHEvQXBXMGZsV1VB?=
 =?utf-8?B?Umk4cUFiYTQ1a1dsRmtlNVR4eTZkZHFqZmNMci8wWDZvbHFVQTM5MGhUUHBp?=
 =?utf-8?B?eHc3c0pySzNTcVZ4bzhSQSsrdEdobVpPcmxrZ0h2SHhmZisvOXEwZ2Y5dEU3?=
 =?utf-8?B?YVdqeGg3K0g3dEhud1ByL3MvcmNwZGpKM3FRUG0rQVdaR3ZoZW1JcWhYNGFX?=
 =?utf-8?B?ZngwNkdnNnJRR0liUzFET0QxNUpjYnNEV09OU0VQYnRReDlXV0pLRVZ1Sld2?=
 =?utf-8?B?T1FhcnlEVVQvb3F0cjh2Z1ZqRVk5UEY2S1ZLcWxaNy9tRDhLWHJZRXlpWENa?=
 =?utf-8?B?OHBFNkVBSkhrekhxUzQyOGhKd0llczZtY1FTeG9CZUpBQllZYnpGK2hjc2E3?=
 =?utf-8?B?OWN2SGVXTHcyL3Z2ME9pZWhFcjdmNTJrVk5LdlVLWWR5M21DVkJEdC8yYVBa?=
 =?utf-8?B?dUhrb0xtRHlWMklmYjJFd1h3VERVdDdWcWtWT1dZSUZLSjlpdDNrWFFzQ1Ru?=
 =?utf-8?B?NGNZbnJIMEIwdDhxTzByTnUvUDF6Rzdhb0x0TEduS3JIVHVOWUdpOEt1emhT?=
 =?utf-8?B?NjhRMFk2b3YzZU5xTDJmQXNZSWZEYVRGbkUrUGZlVm5BTzBlWHdhSC9kRm1D?=
 =?utf-8?B?MFF1QjUwSWtNME5nSE5CQktGRDVXc2NxSWZXcHZpV09zR1dTOWF6dVlKejRx?=
 =?utf-8?B?cmdYOThnR0ZnczZMV0FpQmJ1WDdSeWdtSjhWUUFLSkRmZWlUcDBzTmJDRDd0?=
 =?utf-8?B?V0lQOTFkYWg0K0dRbUh0U1JyOGRvZ1MwN3VJdDNSUWZ3OHY1bTZSRXBLMWtS?=
 =?utf-8?B?M2tjZ3RRU1ZDNUxtYXRvL0lOZGkvaWZ6eitDcW04T29FbTRacmFHeW1EYjNF?=
 =?utf-8?B?cFlMOC9mMzhxU0tCUUFUeUZWdVFTSzIvRUJFOTlWTzRZZ3QvRUFVc25jTHlI?=
 =?utf-8?B?Zk9sTFhOTzRSNnc3LzFNcUF4dE9yL2kzQlRscVNnTjc1NkcveEJpMEJJYzFj?=
 =?utf-8?B?RU9HaTZ1RzFkT2w4ZDBoWW96aHZLckdSL0NMQkh3TDdsQ1Q1U3FIOHdxaFNu?=
 =?utf-8?B?RDg4RmVjS3pvNlkyZUtNaXlQdmVvdzFGd1NpbHdnQmZTSjdNOGZtWG1lWndL?=
 =?utf-8?B?NW90Qm04Tk1zWDI3ek5CM05yY05mVTVOK0ZBcHNpeEhPNzM2aEdkbVEvWEpv?=
 =?utf-8?Q?UN6eCmqZQx2oNiiLiaBMj9XKeRgfWihr7Mf1w=3D?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-fbb9b.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eb95ea9-715f-4933-d264-08df5aab1448
X-MS-Exchange-CrossTenant-AuthSource: VE1PR08MB5247.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:58:14.5972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5673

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

Give the hci device a ->prepare PM callback that waits for the work
queued on hdev->req_workqueue so far when the controller is still in
its initial setup (HCI_SETUP). dpm_prepare() runs after user space is
frozen and after it has waited for and blocked device probing, and
before any device is suspended. This covers the setup run from
hdev->power_on, including that of a controller probed again during the
transition. A controller past its initial setup is not waited for.

A setup that ends during the wait leaves the device up with
HCI_AUTO_OFF set, and hdev->power_off would close it two seconds later,
when the driver may already be suspended. When that work is pending,
run it from the callback right away and wait for it as well, while the
driver can still talk to the controller. This includes a controller
whose setup ended less than two seconds before the transition.

The waits are bounded to 10 seconds in total, after which the
transition goes on as before. A setup can depend on kernel threads,
which are already frozen at this point on suspend, for example when it
reads its firmware from a file system that completes reads on a
freezable workqueue, and a controller that does not respond can make a
setup take longer. Neither should hang or prevent system sleep. A
controller that is neither in setup nor waiting for its automatic power
off is not touched.

The callback returns 0, so the hci device and its parents do not use
direct-complete. With CONFIG_RFKILL they do not use it today either:
the rfkill device registered below the hci device has system sleep
callbacks, which clears direct-complete for its parents.

Fixes: 04b8c8143d46 ("Bluetooth: btusb: fix Realtek suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Jens Willmer <info@jwillmer.de>
---

Notes:
    Changes in v3:
    - Only a controller in its initial setup (HCI_SETUP), or one whose
      automatic power off is pending, is waited for. v2 waited for every
      controller that was not up, so it also let a power on requested
      through mgmt finish after hci_suspend_dev() had already run for the
      transition (netdev Sashiko).
    - A pending automatic power off (hdev->power_off, 2 s after a setup
      that ended without a user) is run from the callback and waited for,
      instead of running while the driver suspends (both Sashiko
      instances). The 10 s bound covers both waits.
    - The timeout message now reads "still busy after 10000 ms, suspending
      anyway".
    - Rebased on bluetooth-next 9e5794dc5cba.

    On the direct-complete finding of both Sashiko instances (->prepare
    returns 0, so the hci device and its parents no longer use
    direct-complete): hci_register_dev() registers an rfkill device below
    the hci device, and the rfkill class has suspend and resume callbacks.
    Suspending it calls dpm_clear_superiors_direct_complete(), so with
    CONFIG_RFKILL the hci device and its parents do not use direct-complete
    without this patch either. Returning 1 would change nothing there.
    Without CONFIG_RFKILL it would keep direct-complete, but then
    device_resume() leaves power.is_prepared set until dpm_complete() (it
    clears it early only for devices without PM callbacks) and
    device_pm_add() prints "parent hci0 should not be sleeping" for a
    connection added in between. So the callback returns 0.

    Changes in v2:
    - The wait moved from a new PM notifier in btusb to a ->prepare PM
      callback of the hci device, bounded to 10 s.

    v2: https://lore.kernel.org/linux-bluetooth/VE1PR08MB5247CF05F85E7D0016A29353D54D2@VE1PR08MB5247.eurprd08.prod.outlook.com/
    v1: https://lore.kernel.org/linux-bluetooth/VE1PR08MB5247BE2C05F27B1A2675FA25D5712@VE1PR08MB5247.eurprd08.prod.outlook.com/

    Not covered: a setup run again later, by HCI_QUIRK_NON_PERSISTENT_SETUP
    on a power on or by hdev->error_reset after a Hardware Error event. As
    without this patch, the driver aborts it when it suspends. The same
    holds for a controller registered from a work item and not from a
    probe (hci_uart, hci_vhci) while the transition starts: it may get
    HCI_SETUP only after ->prepare has run. An automatic power off that is
    already running when ->prepare is entered is not waited for, as today.
    One that the callback runs early can still be running when the 10 s are
    over; this needs a setup that used up nearly all of them.
    A power on that takes the device over between the check for a pending
    automatic power off and its early run is closed by it; this needs user
    space that is not frozen, which only uswsusp allows here
    (SNAPSHOT_POWER_OFF). A controller whose setup failed keeps HCI_SETUP,
    so it takes the (empty) wait on each transition. Waits for several
    controllers add up, one after another. A setup that needs more than
    10 s is aborted by the driver as before. The wait runs inside the DPM
    watchdog window (CONFIG_DPM_WATCHDOG_TIMEOUT, default 120 s).

    On the review's suggestion to wait in btusb_suspend() instead: at that
    point other devices, including the disk the firmware is read from, may
    already be suspended, which can stall the suspend; in the prepare phase
    no device is suspended yet. An error from a USB interface suspend
    callback also does not stop system suspend.

    Locking: the wait runs under the device lock of the hci device, which
    the PM core holds for ->prepare. No work on req_workqueue takes that
    lock or unregisters the device, so the work waited for does not depend
    on it. A concurrent hci_unregister_dev() disables hdev->power_on and
    then blocks in device_del() until the wait has ended.
    Lockdep does not validate device locks (novalidate class), so the
    lockdep run below does not cover this; the argument rests on reading
    the code.

    Testing:

    1) This patch on bluetooth-next (9e5794dc5cba), i386, btusb built in,
    CONFIG_PROVE_LOCKING=y, in a QEMU/KVM guest with the RTL8852CU
    (0bda:0852) passed through from the host to an emulated xHCI
    controller. /sys/power/pm_test set to "devices", so the devices are
    suspended and resumed but the controller keeps its power. The kernel
    is unchanged apart from the patch; kprobes give the times. btusb sets
    reset_resume, and the emulated xHCI also reports a reset on resume, so
    btusb is probed again after each resume and downloads the firmware.

    A second suspend was started about 0.2 s after the first one returned,
    three times. Each time ->prepare waited 1.96 s for the setup, the
    download completed, the automatic power off ran inside ->prepare
    (16 ms) before btusb suspended, and the controller came up afterwards:

      [   23.209907] Bluetooth: hci0: RTL: cfg_sz 6, total sz 71983
      [   23.210525] PM: suspend entry (deep)
      [   23.226087] Freezing remaining freezable tasks completed
      [   23.231241] bt_host_prepare_enter
      [   25.000806] Bluetooth: hci0: RTL: fw version 0x040d7225
      [   25.174182] hci_power_on_exit
      [   25.175470] hci_power_off_enter
      [   25.190876] hci_power_off_exit
      [   25.192008] bt_host_prepare_exit ret=0x0
      [   25.198680] btusb_suspend_enter

    A suspend started 0.3 s after a setup had ended, with the automatic
    power off pending: ->prepare ran it and returned after 18 ms. With the
    controller up (HCIDEVUP) and idle ->prepare returned within 1 ms. No
    "download fw command failed", no command timeout, no lockdep report and
    no warning in the run.

    The control run without the patch is from v2 (base f57f78086ab5, same
    guest and config): "RTL: download fw command failed (-2)", then command
    timeouts and USB resets until the run ended, and the controller did not
    come up on the host either until the machine was powered off.

    2) The same kernel with hci_vhci instead of the real controller, same
    guest setup. hci_power_on() in flight (an HCI reset that times out),
    three cycles "mem" and one "disk": ->prepare waited 1.6 to 1.8 s and
    returned 0. One cycle with no work: 1 ms. No lockdep report, no
    warning. This setup fails, so it does not reach the automatic power
    off; that path is covered by 1) only.

    Not tested with this version: the timeout path, a real system sleep
    (suspend to RAM, suspend-to-idle, hibernation with image and power
    off), the restore path, CONFIG_DPM_WATCHDOG, a kernel without
    CONFIG_RFKILL, and controllers other than the RTL8852CU. The timeout
    path was run with v2, which has the same wait: after 10.4 s the
    warning, and the transition completed. That the controller stays
    unusable until it is power cycled was seen after S3 with the unpatched
    kernel and in the v1 and v2 control runs.

    Tool use: the analysis of the logs, the patch and this text were
    written with the AI assistant Claude (Anthropic), working from my
    problem report and logs on my machine. I reviewed the change and ran
    the tests above on my hardware.

 include/net/bluetooth/hci_core.h |  2 +
 net/bluetooth/hci_sysfs.c        | 86 ++++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41070da03..b8a111e2b 100644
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
index c2065abf7..0754c19aa 100644
--- a/net/bluetooth/hci_sysfs.c
+++ b/net/bluetooth/hci_sysfs.c
@@ -123,10 +123,93 @@ static struct attribute *bt_host_attrs[] = {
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
+/* Wait for the work queued on hdev->req_workqueue so far. The workqueue
+ * is ordered, so the barrier runs after it. A barrier left from an
+ * earlier timed out wait is retired first, so that it cannot end this
+ * wait. Returns the time left, 0 if the wait timed out.
+ */
+static unsigned long bt_host_flush_req(struct hci_dev *hdev,
+				       unsigned long timeout)
+{
+	cancel_work_sync(&hdev->pm_barrier);
+	reinit_completion(&hdev->pm_barrier_done);
+	queue_work(hdev->req_workqueue, &hdev->pm_barrier);
+
+	timeout = wait_for_completion_timeout(&hdev->pm_barrier_done, timeout);
+	if (!timeout)
+		cancel_work(&hdev->pm_barrier);
+
+	return timeout;
+}
+
+static int bt_host_prepare(struct device *dev)
+{
+	struct hci_dev *hdev = to_hci_dev(dev);
+	unsigned long timeout = msecs_to_jiffies(BT_HOST_PREPARE_TIMEOUT_MS);
+
+	/* The initial driver setup (e.g. a firmware download) runs from
+	 * hdev->req_workqueue before the device is powered, so
+	 * hci_suspend_dev() does not wait for it and the driver aborts it
+	 * when it suspends. After the setup the device stays up until
+	 * hdev->power_off closes it, unless user space takes it over first.
+	 * Any other device is left alone.
+	 */
+	if (!hci_dev_test_flag(hdev, HCI_SETUP) &&
+	    !delayed_work_pending(&hdev->power_off))
+		return 0;
+
+	/* User space is frozen and probing is blocked here, so wait for
+	 * the work queued so far.
+	 *
+	 * The wait is bounded: kernel threads may be frozen already and a
+	 * setup can depend on them (e.g. a firmware read from a file system
+	 * that completes reads on a freezable workqueue), or a controller
+	 * may not respond. Then go on as without the wait.
+	 */
+	timeout = bt_host_flush_req(hdev, timeout);
+
+	/* Run a pending automatic power off now, while the driver can
+	 * still talk to the controller, and wait for it or for one that
+	 * has just started.
+	 */
+	if (timeout) {
+		if (delayed_work_pending(&hdev->power_off))
+			mod_delayed_work(hdev->req_workqueue,
+					 &hdev->power_off, 0);
+		timeout = bt_host_flush_req(hdev, timeout);
+	}
+
+	if (!timeout)
+		bt_dev_warn(hdev, "still busy after %d ms, suspending anyway",
+			    BT_HOST_PREPARE_TIMEOUT_MS);
+
+	/* Not a positive value: the hci device does not use
+	 * direct-complete, its rfkill child has system sleep callbacks.
+	 */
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
@@ -136,6 +219,9 @@ void hci_init_sysfs(struct hci_dev *hdev)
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

