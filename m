Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798574749;
	b=x+yn1eiWCS3C+NXA528RN1SVo44geTi4tsUptxfu1P3fOzY1OV7v014jeGbivhna94qH
	 cAwTjWZBiZ7o+7zasRi693imo48HWspGTUxLkBjzpYhDV9idfk45fhMOm/XSEE+pbVPom
	 lb1o5AFjDpphqkonBKmyY/bOleTvlS7J8bvNfFp80BR+C7Em+1vR5GaaWXSD8gJF7ApjX
	 al84xJmVU+K9YLyDOPeTl8jBxkpCguTrCsoKK1kqu71H4nEF6AYJv941Tw8zm7qUClN+/
	 c92V04mFybPyKvixZWUkmX6QYo3XV4ga0goIOK6z4yY0XCrNVo0ubIWWdyj/56oRu7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
	b=v4GE+Y+ku31SJ3oxHXxZomvRPw/NjeVQ25TVyPtTArNIPV97cx+wCyeWA7Ae9q1k+hmV
	 6q+d/Xpx+EzxffVg4wmlAP5AlmAmA9FmDe5WfiInZZ2APPS8badMsqki5PNy5XNBSQwhT
	 GHk9MEj49847p6Mf+jqAM0KOLg8MSWHqoVGy4+KtmG8Rz2X3nZyEWe22EH95Zsn+FmHhu
	 Hq/jm63fnlIE8IE2dMth+m8jaqiAld87LloUyaq2a6hDWPHtTseoNwnpgoZLUwmufzkT7
	 Rpp0TGX+v09AJS52TJMHkypDrxFCVPzyZo81ujdGYd46xssG1T0eC02fKrdBGDWNoHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaB3P2oY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8201606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaB3P2oY
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11782930eec.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:05:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798574748; cv=none;
        d=google.com; s=arc-20260327;
        b=A6ls5OfrCckMMYAxgGZzTdMckdFaFE7y2sk848u6HajXc23HwEZeiJDtkZDHzYGRG6
         4tQ2lwvROOuTtIOMliqDGedFDD4m9KKkOrM8RISwictUReHVTPo1oo4Mjp2pvGnRq98n
         2+uOIp5+dzBjunT3qYkRZkiZXeeSfig5V5Jq5Fxnj53QvUE7A9IutlbV/+nOyGOtsQLs
         peMoU0mm7G/ZAwf3gOkMSPOjxYjteC3Ud3zKzg6gNrJufq1zH0iFrXrTirE15WB6RPkh
         uqLdBNo6AXJqY/464rMuPWLsA680PZDiKOzeCkrKf3j1raDx1Hh9yqNNajEp8rMDc72W
         gTZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
        fh=BpqUvdZ5I65OdhzuDNMo13mV1jwepzilUwrygH6J5Kk=;
        b=UW3Ziv3fD5jKvVYPZUMEHyxRR9aytc5lX3/16EiwA0IwJUxueMA/eDzHFgMddh82Qh
         nIk+gGs0YTzla7Ct3jpXfOvnTyx5NEtaQTELhH4bdAwqjeMquSAHM+/V0qO5YZt+x4yE
         VorB5RjHEnDnqC+TVcTJCfMUNLhx9GihDqwOzAkeekALc26gk39Lxni/eGMsidVf+BGq
         37u6F71bNJeheAurP+YvRU6kT9GA+M5OMOTcBvgC/T5brjmEkl6B+jQF9P1LAxNSVrvP
         GjBlqeuYwhoWxMWyGosHLnG6wsUA0eckgRvfQV3wZoQA0ypHAmNGuwKCX2+AQAaSuh1i
         BWVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574748; x=1799179548; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
        b=XaB3P2oYcSD4xXyAUkwkTzrdkxbNS8rCI6aGzXvzgNYq9eO4CK/vM3cKvGtKsvrMVa
         zfChHOP3X23is0v3toF6ZQ0n3wwrY3pSJI/NMMczQH10kmOqemkTPKva9v2BR5OrCTZ2
         zxQVqKgOgwbByF3y7DvuqyBiiuHe6fcYnd0F9gSTAKsDaCVs2//c1FjR8LgGfo7iLjIv
         iZlGx4mMqttaav512EZeoGCQtLMMHYDWatLFGBtW/aSRhPbbMa9OHxxVvzzIumWhmQ6C
         Nx8BtG+q6Dn6CofrCiVgy1/Y0HiRBUz0LdVLGDKcyxrx5pqGS+KIhtVBglQ/FMsCPFUy
         VQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574748; x=1799179548;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
        b=uylXtYM4rHggqIHRGtjtrwM/vhdmmoJSWoLcBhLiudbb2DXPI+CiCZKjNN0Ab1j5Xl
         waepIvPG1WSpygRa35QC4BQBpPUb1063uO36gi74YUCbdQFyYds2YSlTh3dFzKTJKc4i
         woQIola8qVK7uBpls8UQu1XNa4QKImLgll61tJ3eM+Vzk2q3xTabZukXafHXbBn3NaU5
         kUvcuviv6TqrCC8Ot6WOxPUySImXYd+6xf5QlT6zliCgq3CdBzIK8yVfRh60plotoLZL
         et10N/AF+8NT/FiwdsMFXn6wFykVi0qOE5krgmkyAC4o6Kt/Y2xV4vUd/KT6tiPIIfw8
         TGhg==
X-Gm-Message-State: AB4q+uHpDgSAHSyE2GS4DfvS/xqF6CpAQfn3UFwig0VZsn4qbjNqjf2S
	Y4XwxAGRGGxxOU9hF2OvC6kbgzShmkQMX3KGp4uLA+Fq/K2y2bFZnMbHzwOuxWsKIViGeWxZPU/
	FQ+FRTNG0mh+pEWMBXgV5b1zGTIye5f8=
X-Gm-Gg: AZFdTZeYi119oxOYVFJacGE7c9vk/xXLGNMfmalcy6l3MTS+8/fToscPr+Cb6aiMx4y
	mgVvPilf1s2i0t1QVPqPkW+z7+Y0L3hqjLYTKOm/fBP9t0ENYGfgS6PswVXbVkbjxEGRqfLjJsM
	I40uafIBEYaWE7/rtnG2iPnYCZPej/XKDr2uCIcNprSE+Joa+zoltR+hy3cvTxd+alK2zkaAvVh
	X67sKXUm6a0x6Uc80StOfifl1IYf4/zlQ6J7GK8Tj+KJfwf5ycTUvZUVpqYr2WGQGs6a0QadmxT
	m1XTsB75W8s5Eb/EtPAvSyg1v/x1GZzFS5ljBE+vJy6SUs8REloyKIKKRph6janl/2J3ZyV4x6k
	WYNQbPh+PW+H72RaaUrHEAWbb3ySNvpzDs0RPrTMuTBOcD/Ldoh/STpO8TLNRDF4sruRO1r0Aon
	LPC63HW8vjuX0ndVXHrORRaRmCVf/BDVRn9IbTks+y/3UKs+2fULXDYBrp03lfOiCoN/eFYOJ7k
	w==
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id
 5a478bee46e88-38b2785a2f5mr36379756eec.8.1798574747739; Tue, 29 Dec 2026
 12:05:47 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alan Almeida <alan241093@gmail.com>
Date: Wed, 30 Dec 2026 01:35:35 +0530
X-Gm-Features: Aa3M54qyXxNc61ZHmsgRJLFpvE0c2Gzjr399IvEEGYB87VLGnaVYSENcr-JJli0
Message-ID: <CACfKefARJi_bqVj8ThR=HmneiFy_cfNLDZGM7h6vbzSzSvCn-Q@mail.gmail.com>
Subject: MT7921AU (0e8d:7961) BT firmware ABT crash on every cold start over USB3
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, marcel@holtmann.org, sean.wang@mediatek.com
Cc: linux-bluetooth@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Reporting a reproducible issue on an ALFA AWUS036AXML (MediaTek MT7921AU,
USB 0e8d:7961, enumerating at SuperSpeed), btusb+btmtk, Linux 7.0.0.

On every cold enumeration the BT controller firmware crashes during
btmtk_usb_setup() and only recovers after btusb's usb_queue_reset_device():

  Bluetooth: hci1: HW/SW Version: 0x008a008a, Build Time: 20240219111427
  Bluetooth: hci1: command 0xfd98 tx timeout
  Bluetooth: hci1: Failed to apply iso setting (-110)
  Bluetooth: hci1: Device setup in 2204387 usecs
  Bluetooth: hci1: Opcode 0x0c03 failed: -110            # HCI_Reset
  Bluetooth: hci1: Failed to read MSFT supported features (-110)
  Bluetooth: hci1: AOSP get vendor capabilities (-110)
  usb 7-1: reset SuperSpeed USB device number 8 using xhci_hcd
  Bluetooth: hci1: Device setup in 2479672 usecs         # 2nd try works

The pending /sys/class/devcoredump dump shows it is a real firmware data
abort, not a slow command:

  ;<EXCEPTION> , BGF0, id=0x1 BT , ... ipc=0x921672, swid=0x7310,
                itype=0x731000E2
  ; exception type: ABT

Findings:
 - Firmware-independent: identical crash with BT_RAM_CODE_MT7961_1_2_hdr.bin
   build 20240219 and current upstream 20261207 (same PC region).
 - Independent of the 0xfd98 ISO command: 18/20 cold-start 0x0c03 -110
   failures in my logs had no iso line at all.
 - Deterministic software reproduction (no replug):
     D=/sys/bus/usb/devices/7-1
     sudo sh -c "echo 0 > $D/authorized; sleep 2; echo 1 > $D/authorized"
 - I tested adding btmtk_usb_subsys_reset() before the first firmware
   download on the 0x7961 path: the crash still occurs every time and setup
   time grows from ~2.7 s to ~13.6 s. That matches the reverted regression
   ccfc8948d7e4, so I am NOT proposing that; reporting for awareness.

After the automatic USB reset the controller works (LE scan + inquiry OK),
so this is cost (~8 s + a devcoredump) and error-level log noise on every
cold start rather than a dead device.

Full writeup, both kernel logs, the decoded coredump and the tested patch:
  https://github.com/iwtga/mt7921au-bt-cold-start
Downstream discussion: https://github.com/morrownr/USB-WiFi/issues/107

Is this a known mt7921au-over-USB3 limitation, and if so would a lower log
level / documented quirk for the auto-recovered cold-start case be welcome?

Thanks,
Alan Almeida
