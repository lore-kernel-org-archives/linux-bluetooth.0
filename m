Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301044;
	b=XoYoaQrB/QvYB7hVwfG7b3yKs3w8HF/hDOYUYOfRkQSa4t8t76nL8Fp7QY9cat9Uo8QS
	 n0S+zl5yO+P94DMw1PmaK4z3UJ97UyAz/1y72mdpKfExpHsNrWCc1EXumw7gfWTUd+XCL
	 EfSPC1tdAnuU01P0z7IqPzn3MnWOp0XX68tZ/JS+lfiBQnN3Lp6csmJV3VkBBvpPGf+gW
	 MfhqvKda8eroUBqNPi9CySHGwWNpH4RqhfNQ/l+yIxOz43iyAPHrhqhV0uZOclS5EuMLK
	 velNheXvIJYDLCs+HmIdLv6qU1RYILPxeVhDVhHSkPCy/t2Ce6oZeaMofhG3a55zi9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=3HFgS1/w8QCJhd3bPS5wjMzIhm+raiCTyakeUmLNud0=;
	b=YNAlp1Wu7o+MkzeBJrPPtRIAFpoe6VPq1CHwENjxgowV2N6S1zvz9gX2JtG/4iYQ6X/C
	 6YaMF/sji8+Zq5DWXfL/RaJD80/xhLuq9d/tWfhf1mgft4O1Sp0mKk3/Izjisf40acQ6X
	 rCZwBNIBjaglYSC+LSSwxvGzyhsEKGN0prCbhP9ob/j6P6IM/N7lz4yNsGntxaV5osEnZ
	 Vfwynu1vXZnVYtQZmHl8rG40b+nsm7wLK7+YBcPi5dLWIGyWIgtOSBGgXTZT+naaqVY4i
	 wzUxWzBBqDd5Elsdx8uAYMowpGEUWCBzYgc0DW6OH7nRkiuHzw4FgzJdOcpiaP9Gxdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmpiJRhq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8546606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 02:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8546606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmpiJRhq
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso79489241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:17:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301043; cv=none;
        d=google.com; s=arc-20260327;
        b=ZTndJ1puQnmTX5FNGR4QCzoDcR7C50ARUf1hPPUda8fR9G10I4TIs74RjqNnI5LMlL
         9EfMoXlVJzoIjUiFyBAKv8ChHDrFHzOIaqtwWYL3ZZB7eOT4bVTxyWcoW/dxqJ1aSdlM
         NDlK6qeLsSkklvw/bfBdtkrgpfo4wBCw8hMc34lPFuc71irfVg4fvfJmWk9aYsAm+WP2
         9mvVvjKq3vrSliwQOKxzHmv3dlyshF68wH78AMTxWkFu9N40It/VfZDHbymVA55p5E1H
         axA+f9YfGdv1l+zjHhlLRoVPybZj2PVruZEYF4QlCS4symfSNHLfc5uIRsYMBRXjSS4q
         9dfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3HFgS1/w8QCJhd3bPS5wjMzIhm+raiCTyakeUmLNud0=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=Tw7oMSk90ZQlAQvQ9+AjDN8O0JoilDIY9Hdp2HpydKGwfmIDD6FUfZcfqzrlaj8cVC
         ct2wGI6NMhLV+3rsHqHOFzeDHcLiTcQ4yfw6ZzWpJXU97Pny2Pa8MxT8cCVHbg6dabR2
         /xMK3QXuEIQDYzyB1RPIaq87Uzg+N0g6kVarJT+X6KS0Ba+43rGSrg8e1UzOw9XGHtgJ
         WC/frbHFcIP5MO/YA3Uy5oeR8sYXi8myFbHSYxWe6fo2dlCJ9hFqZzBYdskNa7bN9a5I
         LgVSJVXuKHwlOGi7l7YlsHqls4MCakEX+ekTR3zqTlXnFVzATSCjpsyDSIMCQpxZsrYK
         7cEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301043; x=1797905843; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3HFgS1/w8QCJhd3bPS5wjMzIhm+raiCTyakeUmLNud0=;
        b=OmpiJRhqJP/NdWYaCFaVkHQF42PEemySsO61hJv9/RUQvu5EPfCVRwKuFKGwGtyt4m
         SVQcuH0NtlRxJ2lyL1nz/PEaggdPbjzum2yIc0XF8OFwaMe0uiM55IPTmch1Te8Q1+vQ
         R39xuO55Wkq6U+nuKT7ivvBfuBF4J/dk0Fc351J4RHyGw0OXSy7+/l2RSop/k811rHAm
         htjLUCq+imb/FfxM4yt0rk04GlEAr77pizpe5BWEaPQMXm8/pKIETc7ulgce9SgC5XoH
         vHW7tSHMnc0jsvN8zr35VgDGyfhv1fa8RDuDXW3PZBMAWVwM+9jLLmjbVBJ0+bdYmJwx
         xfZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301043; x=1797905843;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3HFgS1/w8QCJhd3bPS5wjMzIhm+raiCTyakeUmLNud0=;
        b=PWxeDLp4z6Lj6imFvibFoBBq/Mk/VfcfsqZyasmIDpWWo3qTlr2plbNNiIzCd+3fPZ
         wyUDlO2fCoObha/UJUj/FQBEAy81bq5pvO+BaYMQ6Ds85WvJbjYyJBsrwQlp/q7ljTGq
         kpgvaS0TMBaowArmnM6c9VWCQxWZ08eKHLFRGIuCib7Jt1WP0LdfNnPtoZzEYSbWfiMR
         KHs2v/+5QuPA2nFDFiCqowesrVYUQDTuijOW4ZUCFdc4LI0qIuvIVLQEkrL4O8BuBzAD
         KP/7T/FeaawRERjzEARuixVQ7FZrq4yj4fzowYK2dN8J0p009qXbNBRyPJxMrA/eyfH/
         539Q==
X-Gm-Message-State: AB4q+uH0nr+aX3nrnMHV31f9TWoNk8Kx+0/cQyKJZUhLmsiepmU2FY72
	VuomnvFj98yuSgJhNTFGCNcY2uNrlbtrn1zmwoErjabIUdq28DtZ24455RJ/ldIvC9i1FxoDjDu
	1ms6RYk2+FDFnDqC9pP+ubNuSLvTXppyCqaTD
X-Gm-Gg: AZFdTZdIl5F7tPEfjUaI3mUoSzhB98b/pkO4qO+dfwEHjmCeCciLGtijT6Wmc0CCAQA
	1vD/7LrhPS5JVp3CkptFh8nJ8+lOpg1OWsmcgHfUSolioYdYaWlqEdl59f+Ir1m1Op7Qb0W3qgv
	0Z636JSN+sjullJI9/M4AwDEYRkKTcUpiJ2VNVScfWJ1oW9GwRDiUiCTW2HWognpP/yR1eNOiOe
	0RfllAgpScr6oddK+6FFj+eGV1UvWy6z+TW0RWt3oQRWf3/geTNWXg2+gSSytpHJdNbBvtlOErV
	ZC7E5OYuFSsw6mV66ESY1MkUWcSUVU+BYcHWSJZoXMz/qeUA31iIaJFhXRXnxpoLDLGRikBWIPE
	LWfjSx0LK3Z1FQgfDuJnL0ztO59dkOfcg/KXC3h/cu26jDlJ372BrfuqRA0vwY0fKzod/+heiBR
	WisUkY5+/yssdwnINDsXU=
X-Received: by 2002:a05:6102:54a2:b0:7a1:f7d2:e82a with SMTP id
 ada2fe7eead31-7dbbf3a8387mr237664137.35.1797301042687; Mon, 14 Dec 2026
 18:17:22 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alexander Berrios <berriosalexander001@gmail.com>
Date: Mon, 14 Dec 2026 21:17:11 -0500
X-Gm-Features: Aa3M54pKgy2ikT2ptqrdtuk1A7dkcySEcmQyYK-TRdtmOV5wQfIM70-_PAExWKM
Message-ID: <CAAoi4sTeffz2_BtWMF1FkzCiDCvnQn1EBJDLZBxn_3gen_bv_g@mail.gmail.com>
Subject: [BUG/FEATURE] Bluetooth: btrcl: Support Realtek RTL8851BE (13d3:3601,
 lmp_subver=0xd230) and BTNIC003 firmware format
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Linux Bluetooth maintainers,

I apologize if my "diagnosis" is completely wrong, but i had purchased
a new motherboard in october, and had found that bluetooth support on
my current motherboard was limited, so in frustration, I ended up
using AI to diagnose this, if it is completely wrong, please let me
know, and I will gladly accommodate for any questions you may have.
The message it created is as follows.

"I am reporting an unsupported Realtek RTL8851BE Bluetooth chip
revision shipping on the ASRock B850M-C motherboard (AzureWave module)
that fails to load firmware on Linux (tested on 6.18.67 and 7.3.8).

1. Hardware & System Information:

- Motherboard: ASRock B850M-C (BIOS 4.60)
- PCI Wi-Fi Controller: Realtek Semiconductor Co., Ltd. RTL8851BE PCIe
802.11ax Wireless Network Controller [10ec:b851]
- USB Bluetooth Controller: Bus 006 Device 004: ID 13d3:3601 IMC
Networks Bluetooth Radio (AzureWave RTL8851BE)
- Kernel versions tested: 6.18.67 and 7.3.8 (x86_64)
- linux-firmware version: 20261019

2. Kernel Log (dmesg):
Bluetooth: hci0: RTL: examining hci_ver=0c hci_rev=048a lmp_ver=0c
lmp_subver=d230
Bluetooth: hci0: AOSP extensions version v1.00

Because lmp_subver=0xd230 (hci_rev=0x048a) is not in btrtl.c's
ic_id_table, btrtl stops after examining the device and never loads
firmware, leaving the radio on raw ROM where BLE connections fail to
establish (HCI disconnect reason 0x3e: Connection Failed to be
Established).

3. Windows Driver & New Firmware Container Format (BTNIC003):
ASRock's official Windows Bluetooth driver package for this board
(AzureWave_Bluetooth EB611NF v18.4043.2603.1300 /
RTK_BT_RTL8851BE_18.4043.2603.
1300_0313.2026_L) maps USB\VID_13D3&PID_3601 to a 71,269-byte firmware
file named rtl8851b_mp_chip_new.dat.

Unlike existing rtl_bt/rtl8851bu_fw.bin files (which start with the
8-byte RTBTCore V2 signature and end with the 51 04 fd 77 extension
signature), rtl8851b_mp_chip_new.dat starts with an 8-byte BTNIC003
header:
00000000: 4254 4e49 4330 3033 d925 3501 8d9c 0200 BTNIC003.%5.....
00000010: 0000 0000 0300 0000 0100 0000 09ff 0000 ................
00000020: 0000 0000 2400 0100 0000 0000 0000 0000 ....$...........

Forcing btrtl to load the older RTBTCore rtl8851bu_fw.bin (0x8851)
onto this 0xd230 revision does not resolve the BLE 0x3e connection
failure, indicating that btrtl needs support for both the 0xd230 /
0x048a ID and the newer BTNIC003 firmware container format (along with
the updated firmware blob in linux-firmware).

Happy to test patches or provide full btmon / usb-devices dumps if needed."

Thank you for your time and efforts,
Alexander
