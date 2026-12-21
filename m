Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797818977;
	b=XgTVWoeIYfvh3X1VIIgulk5EBo+rOTiYUpgiVMx+656CL6MnAZkrkr4UZIjZQ8CEUoRk
	 Iz7gPq7vtit4/YShvpoVN1Cd5dTLEedwdziE+YjkzROV26t5j/sJj3a+36d1rFqHmp0Pm
	 4rWgtH1zsZ9fa+Af8ohPBwQkTuZFlzsodK9Ib60Mm/dr0yzxG400yyO0XRECGLnalN9qJ
	 E6IzNXcb3+XU8qebQHhlq4fQHkqCvYD23pKi6f3K2rLUGltWoGULHe3rbrKM/EqJE9Ns6
	 Aya+ksaBhmmESqWQmWhMdx5GiDgjWfr74ikqPqdoSAlA/KarjYbmqM/+twBnLb9e8QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=tp5uXRrhLoghYYZhoyG1V0L5oHQ/rFxWblpA8YTaFW4=;
	b=3T9eYCNhRZnPPuvzyDCbaeCa/+YYztkW+kzKl4qpvyuk8lBBi+2PfB2AO75SzpClrqR2
	 XJwAdzS/IcORxR7SoJo+xb+NJw574hADieGu80T4B1AJlQuWCOL1iite9A4olX+TilkL0
	 8YhaFZeVRWftoB6S79rcryAXsQZyKOaDh/Qzz+9Cc13nugPlsWcTtA4f2RnoILkd3bRF6
	 FfUtk5UEWYRvO0tFPRzjjJY6Drl5wSUbErjmf5sZelY01cSkv3udbjVkx/wm0ik9NWYnw
	 kApzLo3P984pJVVBErgZWVwcNGh7eLxeV5CRjNiQHCR7izGETycIcHEcD9XF2A+alEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ui6vL/yW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E23606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 02:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui6vL/yW
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8d8ba0ee8so17905807b3.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 18:09:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797818973; cv=none;
        d=google.com; s=arc-20260327;
        b=o/868dZTvDHhxRt+COYm4yRCWU+J71wH+bz5wdCQvXSpvUnudsB0E56cLt9IkWgOKy
         ew1G/Ofv9oSNbvikrq9VMrYiqhLwmNDe6mgE/8VjsRCJBdA7qQcVRcaHglo+E8jJbDt4
         eA0hpJZTP1ULRpSI4obX549ciZ24krOqJ5QiiVUT6jT8ALFbYk8uV88AtJYzdOif7RXN
         V8zOMkwxxYdVeffZt3EJ0BkLYl+XF70C58E34yM1w5oksFo/PdHr9Yi1tgq38AkAta1H
         1XQlaB7qwiUVEPRj9rFxpemHeX8TJ8isvXNK3+DxY9inL8s+J9Zrhp8k5Kes6SbxNngT
         +sUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tp5uXRrhLoghYYZhoyG1V0L5oHQ/rFxWblpA8YTaFW4=;
        fh=Tw/Ui3v8fgB+bB4ILo5fH92iv5WU37n/yqrAskPegdE=;
        b=EThubMo6z6WDOWUluh6GiQumoSKs/EHHAIv6ZluXWSwLmrhTXWzmPqwABj2yZojl94
         3dcFsP2IiAcNe+3lVsktOIJqPtu6Bhv4Eo4ea/cRZVuQZYp4VL1whqvTemjVXjzZ/BjB
         iJPR18Q9qQ6K9DuUiqmqMEEpCf2p/YD9AAESwKtRe+sChOMi38DTrKncKGG0qdTFk4eY
         XyVzYSQvP8skJdyxQZrx9q8J1Fi1yhJPOocP+aSvB4FQlTrJ+hqllBlAl023SXzK8Mjy
         IckreZOhCMyFE3X9C+iyEVnk4aICmBmIDKEdwBkwXS0S+zvlFmWgJPSDEkWCZidrH3Ov
         zs2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797818973; x=1798423773; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp5uXRrhLoghYYZhoyG1V0L5oHQ/rFxWblpA8YTaFW4=;
        b=ui6vL/yWXLDFml75EEn63oGtsBp2+4Frib3XEC45nbHIA1Qp9QMkWeLtX3WIVvZWuX
         VhYdWrLl1yDBueR/Gy16k8UGOYgBsI4Qrz+aHS+09EWgA/2UtS/a5CShghn5sTrM75/7
         Jik53YP+wuqYlwa7xlIRHybBoe5xZGMuWcmfdSV48nD9R7nCOgvNDnecxclHQbDwH5y2
         Hgnn9A/9gE1RqsGyG+qo/YDWLoHEiPJjP52OaMwKBycgwHuopFfL7IdcVbF8JfILxaWB
         PqQw0bZQ/GkAdZqZ9/HdR4i3DfMLWHwqruDcpH9yvT/7N4+Dd3o+urllKHWfYBI5/OFA
         QR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797818973; x=1798423773;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tp5uXRrhLoghYYZhoyG1V0L5oHQ/rFxWblpA8YTaFW4=;
        b=eDWRFWDkA8bdGoKCUanu4LtPMTTpPNnOILPiJ3pahCY8IH43tHWC6rXbSvDcz5edWM
         gy/+lz7Jk9ID+QUDoxh1Oc7AyuuMdvHldydzYdt/9RDaElQb/iN8iY/M+RT7/hBqa6Gl
         ILxphg7jXii8g5YEkI2lnjIqa2jD3xU2wmSAbU7IBw/9tTU17A5TRu1Yx+z8biDr6zeB
         HmZtn7Jg8xUuVhPVGBnHJt0OUp9T8EZqz+wlFys4WUS1bLsLZXvKxf+9YkTAOy6Mz6b8
         JyriyHNZoKJkIRKS0fLuf+dsgzMYAsRgKmV3NVa3RWxKAKlfmP6jJ9+bFP0Ak3fu03xJ
         HSUw==
X-Gm-Message-State: AB4q+uEtUamSmAPOblKQANUHojdlIEt1unMZ9z2nXvQ4JKQZHGzfA7Wc
	9DfEghDrE4LNhwvp8YxmQHALIAY/LC0Zg2i75DCDO2cmLILEDrEGopMYhvDMn33BXfdgVFAuTP+
	kxqBnw4xYIIvRbzJlwoJvxSjPNDE31rn7c9JhH1I=
X-Gm-Gg: AZFdTZcQSb1WGlHpGSKTuAHpDoI8bmZIp6E6EKabM5CZK5fLB+nxRmC4CDFSNpbOoM8
	YGo85A7YScb2BoYdEmG5nWmYpuZHEG6HPwIseurIFqUzWbshpbnRbF4Li8hZNCPr7DnGYN0KAwR
	7CSR7Kg2y6btDEHhU134iDoDU2tiWXzNXg9At0TwIEhU21SB0l9nAlSeRqkCKxSEHZbogdtVvAA
	4ZfLbtCTXOl+3rcg0RTn5cso9s4JUazECoAWDkCXA17gafFzrDNE57ql5KAsnnHFeURKBTLipPX
	/iCLaLi3wdVAk757JrAWFi4rYBOhRdhsjq44I/tIvxwGMvhfclg5KF+2EJEWIt0UutYYG5YwY8h
	SHv1nrBGQJ/VcsG7jA3Wvvq8zadPARhgKM0QiPK/zRz/jubO3qFjYJrQpJ0L34i+LD2twwmt0ZI
	IYzcQq5dymCUXb5PfSetROLMKYIlADwvRYNf5NT8PCeYoN80fRrZjNCS/rMb4fYAv12lxqnN5/
X-Received: by 2002:a05:690c:c511:b0:8b3:34b6:4bb6 with SMTP id
 00721157ae682-8b8e4af12a5mr19996917b3.5.1797818973592; Sun, 20 Dec 2026
 18:09:33 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carlos Dourado <carlos.dourado.dev@gmail.com>
Date: Sun, 20 Dec 2026 22:09:22 -0400
X-Gm-Features: Aa3M54oDyydMNlRs4EVljC73IXj3MMvPC-egUFZSiua4Z_GiUTv2J2jTrTR3LXk
Message-ID: <CAELOtO4uo5nHSc+7Jw58SH8U1hZ=nZps53ToJaR7p=64f0VD=g@mail.gmail.com>
Subject: [BUG] Bluetooth: btusb: BT DONGLE10 (0a12:0001) drops off USB after Inquiry
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux Bluetooth maintainers,

I can reproduce a USB disconnect about 14-15 seconds after starting
a BR/EDR Inquiry on a BT DONGLE10. Even a short Inquiry that completes
successfully triggers it. Has anyone seen this behavior on this
controller revision?

I tested one adapter on the same x86-64 PC with two stock kernels:

  Arch Linux       6.18.67-1-lts      BlueZ 5.88
  Linux Mint 27    7.0.0-48-generic   BlueZ 5.85

btusb detects an unbranded CSR clone. The USB ID is 0a12:0001,
bcdDevice 88.91, product "BT DONGLE10". HCI and LMP versions are both
0x0c, HCI revision and LMP subversion are both 0x0201, manufacturer 10.

To reproduce with one powered, idle controller and no connected peers,
watch the kernel log with sudo journalctl -kf in a separate terminal.
Run the LE control first, then the Classic scan:

  bluetoothctl --timeout 12 scan le
  sleep 18
  bluetoothctl --timeout 5 scan bredr
  sleep 18

On Arch, LE stayed up. Inquiry (0x0401) was accepted at 0.00 s.
Inquiry Cancel and Inquiry Complete reported success at 5.02 s.
The adapter disappeared at 14.56 s, 9.54 s after cancellation.
bluetoothd stayed running. The kernel logged:

  [ 88.243364] usb 1-5: USB disconnect, device number 2
  [ 90.216950] usb 1-5: new full-speed USB device number 5 using xhci_hcd
  [ 90.573834] usb 1-5: Product: BT DONGLE10

On Mint, even an Inquiry that completed at 1.29 s was followed by
USB loss at 14.74 s. LE-only scanning stayed up for 78 s.

As an experiment, I tested a device-specific btusb change that uses
one round of Periodic Inquiry Mode (0x0403) and exits it with 0x0404
on completion or cancellation. No USB loss occurred in two short Mint
runs or in the 23-second Classic test window on Arch.

There is an unresolved detail. The patched Arch host trace showed a
second Inquiry/Cancel pair at 5.02 s and no Inquiry Complete. I have
not verified Classic peer discovery, pairing or audio with this change.

The reproduction scripts, experimental patches, test results and
kernel log excerpts are available here (commit ef1ddb4db08c).
https://github.com/carl-dourado/bt-dongle10-linux

Would a paired btmon and usbmon capture of stock and experimental
runs help determine whether a device-specific quirk is appropriate?
I have not tested a current upstream kernel.

I used OpenAI Codex to help isolate the trigger, write the measurement
scripts and experimental driver change, analyze the logs and draft
this report. I ran the Arch tests on the hardware.

Thanks,
Carlos
