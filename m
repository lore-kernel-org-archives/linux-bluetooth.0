Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797213491;
	b=dqTug+FeV/Er6L2pkT9IMVZoUQssiSVRR1LAGEwMDuQr6cQmKnFnLD+EZc4Bt1ex6IB9
	 Y5wJpRQVCsvLlpu6RJQ8C1UmS5ON+3fAm7B8Qwu+SWCRzlHgJrioA+A6ALWntpxUMa6Gy
	 HwWk7RoQF8lPKdulooePKRejKIWt9AOuWeJ3Qk0aJpffbfB6KzbvdteH1/QCR5BcE80vI
	 Z/XgZ3PonLzJvjObpEM4QSA91ja2CfxCzlywyLL9IJpBng1mJ1co3IRUZMMhv2mDJqoFN
	 Icb1eLsfL5dDWR2dj8Zfe8ZrCBT4oHA2oJ1Vo4GPRngEvQNezzJTahj/anFHNZjsp6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Mam/nGPQnD3fomC+01QTiwzbVpB+65p1WCizI+8Q7xs=;
	b=3TNAHiu1wuTeGp7ORUoOjmQUEnTFnCMrsqRx/mX3VECeTDfJv4P3NzWgJ/swY/wgRlct
	 X6fcVzzX8tQLFyo4Cg3/MEU4gqcBwAThjRZW+cTuaR8+x1gtaVWrmAwQ1z0AXEVLxAXvX
	 t1LrTNCHcBoigP7KGk6pl20PUvOX6mLKlX6d1hkN/Wh5JOtylFK+PTjlI7m/qIA1v4Ffr
	 MHX23IMO/xM7SysASCQFjwGpBUuxDPRU+t4IDohKFfeusifx64RnWpaZf9sOWqfmKk6sj
	 n1vodZtyp79P80Ps3Y3105UOexZ+axz+gqPctz45gW6x7xXWOSuuIVoNE6GONpDA+cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGKjAGs9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A32606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 01:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGKjAGs9
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so26475465ad.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 17:58:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797213491; cv=none;
        d=google.com; s=arc-20260327;
        b=WV33b+L4/pK/+N+uSQ5MGLI1JWRXQBsa0L2nPk7oFxK45NyouJLNhKdL6WSOoZdsBG
         Fk8ME1XqMw6qqkOFzumpWUUOtmQOOScAdEey6p2XN3Q8rI/dSrpwuDfLlCPuhoX2gHms
         Cb+riAECQa3nAnsVzOg7SIuig5uCRpQnuVhHUKQeXUrOH+kFdzP3FQDrvTYBn0brtPfg
         epXvz22catSZKU+SO0BlRfCGMpdYfHHTS2bDwpVbxORs+Ep3HE4wiNpIWznvKyPGIExo
         9sqhtJylky7C0ENn1LC9TT+1uf+Vk9DNUtkpj3a1LiVSqYYNh/dIzI6/gX87IPBj34GU
         UZRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Mam/nGPQnD3fomC+01QTiwzbVpB+65p1WCizI+8Q7xs=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=TeegFUw38N/i9tpuP1nR+BeoQy5H0dtik8g+deI4hyg6KuCkQkqWFIa65/rHWTnrZl
         U52fO9rPZzoDNwcO6udyvi/N5vd8rkaNFpMCDOoEeTLCzEtQiitFPQKfPZygh4xq57x6
         pKXHuErAK454x5YXEadUeOrmPtuFosj6T+krhhFAOE5pD2JTeMu8x5pRUhqXywKGec+g
         nmUE3oPlafTJBOA5bUs2asAGoAhpXw2ed1L9cibT87/qCpwm7pSVio/TDCar4DjRo4u5
         uERxxDzowTJekUiSagutJTMGVCpazB46KQcfi2gmEHhvUAfZZiWYf7vyhdRYdEhljaym
         wOMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797213491; x=1797818291; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Mam/nGPQnD3fomC+01QTiwzbVpB+65p1WCizI+8Q7xs=;
        b=iGKjAGs91tpnAc5RYVO+2PgQTvvt7zm3y1hH6ZoQLt7nNjMEGVz9FbCNjYGu1rdJ6d
         saDr1sOY9oeXI4hc8imDBZjc7DoschMbY0Qc8m+MyESioNmJ4Ypg8bvkvlGxBSZ3If/M
         eQ6QuWx/Yj70fZm+2nLQAmp/DMmIuV9+/obXKa3ur5CbOdLa4/KfvVHjNF+ZZQ442c6N
         6uhgsE+xo7DrNQbh8uE50eQ2OAifeAt+6w67ZwGJyVk13xrcG4yUqrZJ0MoE16GdqgC1
         1VaDyawddVgOXrged0YfU/JRC9LYQ9Qr/djftqqv18iQn9yWGPQjLPBY/xPKTzktK8Uo
         dnNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797213491; x=1797818291;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mam/nGPQnD3fomC+01QTiwzbVpB+65p1WCizI+8Q7xs=;
        b=dDBrMbors+dngpSKAdi7CSThZq/FMSMHcGW9ViJjvCb4nsbkAdlcq/DL+wLF8z/UTX
         ltRFVUOKxAaJf3/RwbEnXit1j2yfdYq4l9zSI2p2VKNSjseiV5vyo9PULP29DI+Wl99y
         zEKTB7Xv+AML9ZLVxwDi6cYZwLqD2jjS2d3iKDU1vnhSMDxpDB02bJWQickHNoX3JQ+I
         utcwUHcgcRzRX+W2UwcTaS+EoJLFigAfaxEP5+ixSFUDpHqxTgqmDv1C6IUsE2fC9l18
         ZHRHG15PC9SbZWrfItj7Li19+8x2GcDfA/+VcLVh1nCUAHHi5cgMT5btPczMLlLfoJD+
         AEzA==
X-Gm-Message-State: AB4q+uHHIDeuxNqpai9bn3gJBDu7OBLiARFaBXS5gvJZztkY189CpY2g
	n7REZyjIk0TqGz9RzHGiVN2jQx8p1fvftX+PI7YbOB3l+go/9YtZhDy5DlxfGF/amDJulYG6mKR
	CrT/4ASSbJ3EFwh8Ep7SEVJ6Z3IItgqdzKnKf
X-Gm-Gg: AZFdTZdvkLiN6stcKOH5HxVZzBsZvxanQKLs8klEJi14aOqx82T/Dx+pQLM8HyHZYRO
	rJDL/IPfzyhR1h1/SNRRg0nqOfsWHpTQInMXiEhL7arsIv61NRpvfS8qHxMXwlVsW+DmYtNAlCc
	ka3TZpAXeGox2+7lz0S7zyHR5h9fVGCgTQxlxcvZHg/IT7c+ULdg4TfPVVRYhcY90QHwo69eNqr
	NSl2eYfVZn2VU3cZhotDz3Z71xjesJ6OcFyaLOxJ+EpGr8v8pH8BtA5la8HnUhFGMVwaOZyk9lZ
	jveoY8j5rPZmWW0qgo6hQwo3mc9XJ1EJ2PeB+LNvAIVj4vPDcFp5ZRKuFtSvzgQn2G/LMFuIdkg
	EHkbF2PIuus7i8QvP0fbd9mTtw6ADKQ4DNS+l3hs5rj6d8qXFZJSKaxSyarkSpM4pcwem
X-Received: by 2002:a17:903:984:b0:2f0:6cc3:74ec with SMTP id
 d9443c01a7336-2f49f528722mr39919125ad.12.1797213490558; Sun, 13 Dec 2026
 17:58:10 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "S. B." <slb1900@gmail.com>
Date: Sun, 13 Dec 2026 18:57:58 -0700
X-Gm-Features: Aa3M54q4aAT2KeTbFuoSjW7We3Sgn33c4J0gDAIE2b-cY_R6cwRXsFIe6vfy13s
Message-ID: <CAK-H69X085SK6+cwO6TQMvQmWa5i9fZO0DFDTE19RvL=giLjdA@mail.gmail.com>
Subject: [BUG] Bluetooth: btrtl: RTL8852BE (0bda:b853) fails setup with
 -ENODATA on opcode 0xfd53
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi, reporting a Bluetooth initialization failure on a Lenovo laptop
equipped with a Realtek RTL8852BE combo controller (USB Bluetooth ID
0bda:b853).

On Linux 7.3.8-1-liquorix-amd64 (x86_64), btrtl loads the firmware and
config blobs successfully, but bringing the interface up fails
immediately with -ENODATA (-61):

  Can't init device hci0: No data available (61)

In the btmon trace, Vendor opcode 0xfd53 (0x3f|0x0153) returns a
14-byte payload where byte 0 is 0x00 and byte 8 is 0x60 (`00 00 00 00
00 00 00 00 60 00 00 00 00 00`), immediately after which the kernel
closes the index without registering a controller in bluetoothd.

System & Hardware Details:
- Kernel: 7.3.8-1-liquorix-amd64 (MX Linux, BlueZ 5.82)
- Laptop: Lenovo (ideapad_wlan / ideapad_bluetooth platform)
- PCIe WLAN: Realtek Semiconductor Co., Ltd. RTL8852BE PCIe 802.11ax
- USB Bluetooth: Bus 003 Device 003: ID 0bda:b853 Realtek
Semiconductor Corp. Bluetooth Radio

dmesg Output:
[    1.284390] usb 3-3: Product: Bluetooth Radio
[    5.521393] Bluetooth: hci0: RTL: examining hci_ver=0b hci_rev=000b
lmp_ver=0b lmp_subver=8852
[    5.524389] Bluetooth: hci0: RTL: rom_version status=0 version=3
[    5.527385] Bluetooth: hci0: RTL: btrtl_initialize: key id 0
[    5.527393] Bluetooth: hci0: RTL: loading rtl_bt/rtl8852bu_fw.bin
[    5.529068] Bluetooth: hci0: RTL: loading rtl_bt/rtl8852bu_config.bin
[    5.535374] Bluetooth: hci0: AOSP extensions version v0.96
[    5.535383] Bluetooth: hci0: AOSP quality report is not supported

btmon Trace (hciconfig hci0 up):
= New Index: 00:00:00:00:00:00 (Primary,USB,hci0)               [hci0] 0.186159
bluetoothd[189902]: @ MGMT Open:.. (privileged) version 1.23  {0x0001} 0.186160
hciconfig[190020]: @ RAW Open: h.. (privileged) version 2.22  {0x0002} 0.673816
= Open Index: 00:00:00:00:00:00                                 [hci0] 0.771212
= Index Info: 00:00:00:0.. (Realtek Semiconductor Corporation)  [hci0] 0.771229
< HCI Command: Vendor (0x3f|0x0061) plen 5                   #1 [hci0] 0.771297
        10 38 04 28 80                                   .8.(.
> HCI Event: Command Complete (0x0e) plen 6                  #2 [hci0] 0.773847
      Vendor (0x3f|0x0061) ncmd 2
        Status: Success (0x00)
        ef be                                            ..
< HCI Command: Read Local Version In.. (0x04|0x0001) plen 0  #3 [hci0] 0.773945
> HCI Event: Command Complete (0x0e) plen 12                 #4 [hci0] 0.777111
      Read Local Version Information (0x04|0x0001) ncmd 2
        Status: Success (0x00)
        HCI version: Bluetooth 5.2 (0x0b) - Revision 11 (0x000b)
        LMP version: Bluetooth 5.2 (0x0b) - Subversion 34898 (0x8852)
        Manufacturer: Realtek Semiconductor Corporation (93)
< HCI Command: Vendor (0x3f|0x006d) plen 0                   #5 [hci0] 0.777309
> HCI Event: Command Complete (0x0e) plen 5                  #6 [hci0] 0.779843
      Vendor (0x3f|0x006d) ncmd 2
        Status: Success (0x00)
        03                                               .
< HCI Command: Vendor (0x3f|0x0061) plen 5                   #7 [hci0] 0.779907
        10 a4 ad 00 b0                                   .....
> HCI Event: Command Complete (0x0e) plen 6                  #8 [hci0] 0.782848
      Vendor (0x3f|0x0061) ncmd 2
        Status: Success (0x00)
        00 00                                            ..
< HCI Command: Microsoft Extension (0x3f|0x00f0) plen 1      #9 [hci0] 0.783162
      Read Supported Features (0x00)
> HCI Event: Command Complete (0x0e) plen 22                #10 [hci0] 0.786964
      Microsoft Extension (0x3f|0x00f0) ncmd 2
      Read Supported Features (0x00)
        Status: Success (0x00)
        Features: 0x3f 0x00 0x00 0x00 0x00 0x00 0x00 0x00
          RSSI Monitoring feature for BR/EDR
          RSSI Monitoring feature for LE connections
          RSSI Monitoring of LE advertisements
          Advertising Monitoring of LE advertisements
          Verifying the validity of P-192 and P-256 keys
          Continuous Advertising Monitoring
        Event prefix length: 8
        Event prefix:
        23 79 54 33 77 88 97 68                          #yT3w..h
< HCI Command: Vendor (0x3f|0x0153) plen 0                  #11 [hci0] 0.787236
> HCI Event: Command Complete (0x0e) plen 18                #12 [hci0] 0.790159
      Vendor (0x3f|0x0153) ncmd 2
        Status: Success (0x00)
        00 00 00 00 00 00 00 00 60 00 00 00 00 00        ........`.....
= Close Index: 00:00:00:00:00:00                                [hci0] 0.790307
