Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412784;
	b=zf4zvC9UgMvJAI877KTSO+DXSjDYP+XzP6JYVjdoDnf39VziWpOrZ5jlokvvxLQpeqVC
	 2vCRyO0y+m186dYTC5cL5ADm4orHOs6juyTmwB9OKPWFkzWDd2wPeukEWNsvy/z1WELMb
	 swsR2jaCGwi5uLuNh5/pM+k2qkfEOr/0yOeOQpGocONWa48/AksSYzyJopN1Weg9pHgIR
	 8kuuHm2I6qbgvOwxUYPU9mEpwtVH8swRohVkinHNg0tgJTSG5Ghxajs4/QNF02V0X2W8I
	 eG0KdT4atmGL6yP9z/9m6TRFxqhDic7E5TJFiXog44oQhNV/RQ8yiM74Yhkx8SYcBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=Ubjrc/id7W1kVKtFpo4xkPMSlfo3eL9xdkdPpY+bpGQ=;
	b=sUFOepIg0jY1NQVGt/FXyXh9qwZyPLJ5UulTaqEVPDNE+5IiaPIff4UUfrqChVayplW/
	 2PzIoR3UlTyNVvfLaQPY83JS9DKBBp8mbrm8i3sMY2bOkW6cPgAKBcrMe6G8Ir1FNEUe4
	 HrCUxbT8HXI1Nlqz0AAamSgRJX25ebI4vnMx2z2fLgxQM4KxxhWZp4q5lt28Nis23HFbf
	 8Rjb1dBRP6ZuZmUqip6hvtHIE8bYIQaACaX6nWxz4Qp+LkadXfMg+NcyT7+2EDLOzAovS
	 vCDnK/vpVLCUFmMGv3cUxioeLyfvdwCce9w29ePvjn6y7vID5vegJaNP8DzHOZ6E7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Tj8U6nRB;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C46C606A320;
	Wed, 16 Dec 2026 09:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C46C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Tj8U6nRB
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jq7fN21Djz436n;
	Wed, 16 Dec 2026 10:19:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797412780;
	bh=eg4G9FnujXm4io7BioBSva8zxbtItWFsS2HIIs+rAfs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Tj8U6nRBdv/yj02dxEjydSTclKapaHAhF+6PlQA8PbBASV1G0BTiC3Zlkgh6S9E7f
	 IZe2oAnXyb9WVNFk5vC6jjlhFK/tD9Om79CCyYpqBd2M3Q79oITsqheSuNUJJY6TED
	 8Z8tRxvJ28+hQLTtZEivDINPDeoxNFozDxUygCjKFOkDLZUXURaA8Oumr/5Sxr/KKa
	 1dD4JmnR79LlH1vGjCxu2eQ2A1bA78oPRSURYwF9/kFyRSiFNT8nalqoAZ5B03bG0H
	 8MMywufdX4DIOtBcLsgobBWC3jTdsn+fU+HQGducF4GC/+lvHZnDqQV50upsV4yDna
	 bJ6+vCV64qCqg==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jq7fD4xXgz4NTt;
	Wed, 16 Dec 2026 10:19:32 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jq7fC2gP3z8v5n;
	Wed, 16 Dec 2026 10:19:31 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id BD2575FB65;
	Wed, 16 Dec 2026 10:19:22 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <c83f740c-eab3-4cc9-b9e8-a540a74b7eb9@leemhuis.info>
Date: Wed, 16 Dec 2026 10:19:21 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] mt7925e: Failed to start WM firmware on 7.3.8, works
 on 7.3.7
To: Mirian Shilakadze <mirian@msh.ge>, linux-wireless@vger.kernel.org
Cc: regressions@lists.linux.dev, linux-bluetooth@vger.kernel.org
References: <7da849d9-0030-4562-aef7-7c065bc67dcd@msh.ge>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <7da849d9-0030-4562-aef7-7c065bc67dcd@msh.ge>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179741276306.3213970.8634004386226152436@mxe9fb.netcup.net>
X-NC-CID: 6VRrcPoWIN3bfP5uC02TotFc75eGnDmWf075rpe0f1eTmFfynSs=

On 12/13/26 04:15, Mirian Shilakadze wrote:
> 
> After upgrading from 7.3.7 to 7.3.8 (Arch Linux, linux 7.3.7.arch1-1 ->
> 7.3.8.arch1-1), both functions of my MediaTek MT7925 combo card stopped
> working:
> 
>   - Wi-Fi (PCIe, mt7925e): "Failed to send firmware" / "Failed to start
>     WM firmware", followed by AMD-Vi IO_PAGE_FAULTs and "hardware init
>     failed". No wlan interface is created.
> 
>   - Bluetooth (USB, btusb): the device never enumerates. Repeated
>     "device descriptor read/64, error -110" and "device not accepting
>     address, error -71". This also delays boot by about 60 seconds.

Thx for your report. FWIW, reporting mulitple problems in one mail most
of the time is a terrible idea -- unless they have the same cause, which
might or might not be the case here, as it lacks a bisection. The report
also lacks a crucial information: if mainline (7.4-rc7 or later right
now) is affected, too. All that can cause nobody to reply -- which is
the case here.

To sort this out, please test latest mainline -- and if it is still
affected, bisect 7.3.y:

https://docs.kernel.org/admin-guide/verify-bugs-and-bisect-regressions.html

Ciao, Thorsten

> Booting 7.3.7 again fixes both immediately. linux-firmware was not
> changed between the working and broken boots, so this looks like a
> kernel regression. Reproduced on two consecutive boots with 7.3.8.
> 
> Hardware:
>   Board:      ASUS PRIME X870-P WIFI (BIOS 1006)
>   CPU:        AMD Ryzen 7 9800X3D (IOMMU enabled, default settings)
>   Wi-Fi:      MEDIATEK MT7925 802.11be 160MHz 2x2 PCIe [14c3:7925],
>               at 0000:07:00.0
>   Bluetooth:  13d3:3602 IMC Networks Wireless_Device (MediaTek),
>               USB on xhci-pci-prom21
> 
> Software:
>   Working:    linux 7.3.7.arch1-1
>   Broken:     linux 7.3.8.arch1-1
>   Firmware:   linux-firmware-mediatek 20261124-1 (same on both)
>               HW/SW Version 0x8a108a10, Build Time 20261016232915a
>               WM Build Time 20261016233029
> 
> Log excerpt from 7.3.8 (broken):
> 
>   usb 8-2: device descriptor read/64, error -110
>   usb 8-2: Device not responding to setup address.
>   usb 8-2: device not accepting address 4, error -71
>   usb 8-2: device not accepting address 5, error -71
>   mt7925e 0000:07:00.0: ASIC revision: 79250000
>   mt7925e 0000:07:00.0: Loading firmware patch:
>     mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
>   mt7925e 0000:07:00.0: WM Firmware Version: ____000000,
>     Build Time: 20261016233029
>   mt7925e 0000:07:00.0: Failed to send firmware.
>   mt7925e 0000:07:00.0: Failed to start WM firmware
>   mt7925e 0000:07:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
>     domain=0x0014 address=0xffa30040 flags=0x0000]
>   (about 40 IO_PAGE_FAULT lines)
>   mt7925e 0000:07:00.0: hardware init failed
> 
> On 7.3.7 the same USB device enumerates instantly (idVendor=13d3,
> idProduct=3602) and mt7925e initialises normally.
> 
> Attached are kernel logs from a broken and a working boot, filtered to
> mt7925 / USB / xhci / btusb / IOMMU lines. Full logs are available on
> request.
> 
> I'm happy to test patches or a newer kernel.
> 
> #regzbot introduced: v7.3.7..v7.3.8
> 
> Best regards,
> Mirian

