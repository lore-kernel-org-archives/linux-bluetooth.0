Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798473850;
	b=adWrG8IRsnXnAd72vIiC24mOBqk04/xQdxpg0p8Y5QPzX+I5B6L+Wk3zuf3aEBA/X52l
	 aHiZ1rUZS2xDs/BvaK3w0nAF7rs6o1cOo90JkuyV0tPM/EYwHJPEHQF8izvAOlBJ/qLMj
	 WfWJ1zhckCPw84wGoca47HNQ2PGOU+EpC4MwAeriuQreIAeMRQkPOcPyhDVaMHsQp9nVz
	 tBJcMtw6nNnQlPhEbzf2uM5yxHWQrDy9pPNwqQybCMzkGBIbR9+2LNYLqmdxOswHDW+so
	 NKd690ZO1kVAH1LYElwTEyNwqBJRkwuK4pi4ejRK2DrRI8Ce7iImrROaC8lHxZZvqJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
	b=qoYGP1PJwueQnfv/wYvj6QuFXWA0BAmAJ6rmjDufX//2b7ZxCjOV9Q+sqfLBW4v3U56X
	 xlGYFGTXWqW6dG+SgAmF/38XFYmu+BqWPnVLue6Na7WaIqvKybCJJnCI2dNGFha380qmz
	 d8fp96Win4QuGnpXrdv9gHtFOQHbDBsc7aiPuhpUhpd2YC5NGmTGjAPVKSRG6P/MJ3ksr
	 RjqkWDzGhGh5Cb0Z1lufaX4CvHihKIQn7hEu8t38KvKWRmNpy+WH4/StevSsPBsu8V3JE
	 PVJKyeHFrUeCtMZycKDn16PmmrGkgz1bLaXk4/u1rBrFt8EuSh2jLOIQNIPUS2weN7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFv2wve9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC80F606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 16:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC80F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFv2wve9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso10643579c88.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 08:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798473849; cv=none;
        d=google.com; s=arc-20260327;
        b=XpQNTS/xLKtKXRcadUHlTSefTQQrKB+Mt3pBO/BqzaDaSRZT0MfGKpPViRMMdYXUvh
         9pE0JidTYVksPIgoD6xd46nT/R29WIFjxJuEMwmFYsSuAsIKI05ZzxNsEfr+kyHX/cLz
         vkE9dn1y1e5bPmflebegl5IIpdxgvVKtY1T32mVg9uj2HI8sWwrajej5VGUezXNKS2Rz
         unmKCfl1JmJv2/adPpFUc4LBfkm3oa59p0J+hX+0UyLUPU4kx/ZvM7t/Mec3N9zEOJn0
         ct65moVI19aCw0aDQqTS81sh1rfNeWxBlyCX42yUeWUwKr2VKJlyecLYIRvRAKCABB+P
         ms1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        fh=hZJSdpYBDxu/O03K5C01NrkV9iV4mKVJPTbmXPoWUr8=;
        b=ghyfp/Jn9BV7y0Y0NRKACdSuHr/tzBCFJXEtWB/evOKAN0WAIrk3ZbPf3eCwBPC9Hw
         hjHMKaopSDHsBHgxXDz9m0KTCpeWWUuNZVl38RP1g4T86W/O4gdeJ95yr/+KYpCe+RAV
         YPVifd4PYSWvNxft07ZKckeLdXtcHNeChOsxgTj5gPAyrfXzbNCUPwPnCqJf342tgGPa
         BDlUFegOH8eEApxfpxFKQBniJ+2GjoMLkKTlbbCxqE2M/mUEXzgj9MWbubr6fhfMCZsm
         E5HG205msd5OeeNAv0szLU83zr0A4iEhog+PYai8r41FwP9ZVgcutAAdjVskaVSizwQ5
         Dgzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473849; x=1799078649; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        b=jFv2wve9Vjh71qsXfcTegZAC1v2BiRUEPAg6AQ7o6KCwqrKTNZoADTBcF09qe2cGSG
         4LqIr7K8b7T/xD3KNIdutOzyBhM/PLcne6DYjjiOR+AvTYpwI7OnnCtV2/BHi9J+9Kot
         o4CZhnRiMDHiBIY3LZhcrQMb4mzi8ijHlxQuVuwaj+uwsJiQvJ7kaGgfM/Um5fwT7ZSS
         AWdhRInIv72Glt1IfZAbalBcSsHwAbCsNjvKSOrIGLj39bzwQulv2qEBH7wD8/fQ79Za
         Q8NfaBNdgbpZaL5/87FioG2lKby+guhN6rharw9pLgQAG8YA2mnyQIX/Hjk8t6rCyt/k
         l8SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473849; x=1799078649;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        b=DMU0hcvJjYijAitQtVNvMkP32530eg/1rv2m6u0YdKjnWJckzzdhdqF4HAQHhFTlfr
         1DPXKLETxhfkCB5R1BlcFL/+Zg7+JMuwndnm6jNuWsNao1JQiC7kasa+rjXKhSr9R7k9
         aWgQjqtOANKBoHBYdF/vzcwHvdvpMJVPNurINfqHNTPul2kvz7zcdQod4ZZZAapoAKTv
         sC9uqnI64adj94GUW6IQN0IzGGYmDpcSsFsrQ1wAf1TtCPDwcnPKzOw1uLkPqnT8xxfk
         U7tohB/Za9ZsYX6YAS+Cw2Vp4mVG9aDXdDGLin+HX4pSzZOoxvOkcxUzlrBjtBLVaVFd
         d17A==
X-Gm-Message-State: AB4q+uEt8OMc6Uf395X0R7SVoiMJPWogliiAl5i3epH6S+Ju/O2iOmTb
	+hp+Bj1IT9R9uJ5AtQ0LFgk5RnjK8w4KpaJuRjUMtUKc2I4BRkRjsTwe1VbVYNvALcZIrzejiHa
	abjZoVBjwGAZyL7DTp1K+SI7TslwKJC8=
X-Gm-Gg: AZFdTZdatiP8v/ZB07bFlHd4/tFkSS07rN6443pMpxwzAHpZRiCkRq8Hpxy2Nu4JnVA
	xo/EnVPpBKxb6G4UcKz5y/tImeLOq1Px8+HnzE8Xaq4h5NmZTib6Y59+CtXZNXzG8UHsTjQMP7P
	//RJijtEK4kO+ijwj5xK0N81RB7JpAMjGxCXmbDfDmhs9/VgeGJwk7m2lPniDMvuDWLY/VUwQtK
	viAD+40IIFyWPp/niFQLOX9WQtSntmro7sBkx1gGD93pHPhSqgdZ/9sHwHvleQ9KKWqIalXqr30
	S4fGGhbBdP8U9/RY6+cIjgqJ1AyrROcDIcEOvJOm6vN1KNs/GTTlRh8aRpE9Uj6KiPbigI/vf7g
	+vEvpEgrEpgcLrBYTMVYzoy9S0PPmFV4QWv1hl1iR5YSVx1zm0zzZM9nuA12Zz5Xz4Xt/mgFsUf
	r4K0PR7PEgAlAIANFyh0xlVJw+zwtFLocm9g==
X-Received: by 2002:a05:701a:6952:20b0:196:e2d0:129 with SMTP id
 a92af1059eb24-1c9b28bb8c2mr19055924c88.2.1798473848636; Mon, 28 Dec 2026
 08:04:08 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dennis Soong <dso2ng@gmail.com>
Date: Tue, 29 Dec 2026 00:03:56 +0800
X-Gm-Features: Aa3M54qMoHyk-DhQNxj01B8KDDrkxftSHfzqHG13RyFiRFnssTFOjgc0C4lwWJs
Message-ID: <CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com>
Subject: [REGRESSION] MT7925 Bluetooth WMT timeout on Framework Laptop 13 Pro
 with firmware 20261126113256
To: felipebustillo@outlook.com
Cc: linux-bluetooth@vger.kernel.org, linux-firmware@kernel.org, 
	linux-mediatek@lists.infradead.org, chris.lu@mediatek.com, 
	sean.wang@mediatek.com, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Felipe and all,

I'm following up on this report:
https://lore.kernel.org/r/DU5PR02MB10474BABE37E0F77974BEAB42D924A@DU5PR02MB10474.eurprd02.prod.outlook.com

I saw the same WMT timeout on a Framework Laptop 13 Pro with a different
MT7925 USB ID. After two warm reboots the controller was still missing.
It came back after I switched only the Bluetooth firmware to the older
build and shut the laptop down fully before powering it on again.

  Framework Laptop 13 Pro (AMD Ryzen AI 300), BIOS 04.02
  MediaTek MT7925 (RZ717), USB 0e8d:0717, PCI 14c3:0717
  CachyOS, 7.4.0-6-cachyos throughout, BlueZ 5.88-1.1

The first failing boot showed:

  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261126113256
  Bluetooth: hci0: Execution of wmt command timed out
  Bluetooth: hci0: Failed to send wmt func ctrl (-110)
  Bluetooth: hci0: Failed to read uhw reg(-110)

Cycling the USB port and unbinding/rebinding the xHCI controller did
not recover the device. On subsequent warm boots, USB enumeration
failed before btusb could load the firmware:

  usb 3-5: device descriptor read/64, error -110
  usb 3-5: device not accepting address 5, error -62
  usb usb3-port5: unable to enumerate USB device

I verified that the decompressed Bluetooth firmware is identical in
linux-firmware-mediatek 1:20261224-2 and 1:20261224-3. I left -3
installed and put only BT_RAM_CODE_MT7925_1_1_hdr.bin from
1:20261124-1 under /lib/firmware/updates/7.4.0-6-cachyos/mediatek/mt7925/.
The Wi-Fi firmware was unchanged for this test.

After the full shutdown and power-on, the kernel reported:

  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261016233221
  Bluetooth: hci0: Device setup in 1660005 usecs

bluetoothctl showed Powered: yes. I haven't tested a full shutdown
with the newer build still in place, so I can't separate the effect
of the power cycle from that of the firmware change on this machine.

Thanks!
Dennis Soong
