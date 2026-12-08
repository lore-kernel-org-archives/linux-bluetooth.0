Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746570;
	b=Tk+lfhFNhDUWWx3iZO7Eanvih3sfNjbWxitjHqGDMLuh9fXxsYfF0FWc04Cbdr1y7BD5
	 VNGZp7DLp9WXQpIB6DVUm9i/0vf7OcVbpIaWnnvzhWFnkZXV661oJpn2LN1RXicvJDWDr
	 PwaSAbJ495/ds7nOf+s4aQK6ksPwBOl3ZK+bD08mFbiQAJrFrUsgTf4k5V6WIz6+7GtTL
	 tvBi+sjWIOlx3bflFh70e9OM8qm+f71IuHx5OCWoP3pv411HQY4WFiv0qRA5Yqt0sj0Gh
	 CBfp5jIb//qBKBdmfESXmmifkHYbQXvbHUgbTr+xfTLLmC0ctBCKD/Xl2/b1K+fpQ2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
	b=z1aumiMzmFTan40Q5dVw8sMneCY91tZ6aKPKCmoE4qmG85+l9rbB6GEmhEOQcJ7O3r/K
	 zK6EAQhpBhnj0tQUs5WbpY2+5x/oNeK+jk9MtaQEpq/9gvFPqZrUctsvzxDL2l3lf1N+S
	 xdKYta5fqV+b4A1Zz7OpqiPKhVo7ylhPPA5R1xSWKd82wn7KcST6X7rI+nFIvgCbIJfDw
	 rbtzMrELUTet6edyh8w/VagGbfqfsbuKpPtmVCjtngBCcFRd3Aksb46wzGxrjeiRGZU99
	 YbWThA3bmsCMlbR/dt4y61MhEVRX28tOGpZE+N0mntsGSV6UqDFFLQlP/0B9pdy4Rhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXlJPWcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B81E606A336
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B81E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXlJPWcF
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b51871c5c4so8303257b3.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746569; cv=none;
        d=google.com; s=arc-20260327;
        b=HzdaX7g5jtH0zOwgbO2lOi4+lq9vKTkibhMaiL3URzlhz/2HyeIGVnI0qW/I9pcxo1
         RHpnSmYE///Z6VH+0f2Oo3WUdjLw4+wudpZ20uuq7JnjUiocD2MO1ux5gIbskPzkEiDY
         2YqdTJUdluO62kirgKwZEzPlN2kK8iDia69er2hfEPCSP4w6SbfBwVd3TDPBKs4FLNKs
         EXC0Z8OhNY6yonyRaXphF380MilMnhm/r1sI42HCvhsfheChETzOg+JirebxFjrtkKB8
         OjDJ7abbQ4bGuJZk7KXMZVhxs5bf3q7t/NBX/9OWMUpEcIVS7XWoD6RnT05GYK+qiQx8
         gVDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        fh=K6t3n2NiwvssPsUxub9j3W1E5mUGsVelP+rXuaTd6ok=;
        b=M+/9zB77DYf0jQrrgRiqzEmkULdNq2ia8156nhSsM6Yuj337dR9cy5CePsZy506gFy
         Bpnc+N7q0k9xwY7RYK7ZwcRWFEO27oseXcZhQId+zfWr9xQ3PRpIxJgNIaWyMbK3ljwV
         vFSVA5npWpNJT/F9XWyh9PuSTb49RhPxcs4LEa8S8LnDIfni+j+MFoZAmnSBtRNA+Et4
         zKwQ1Y1NPmb8UacKkjQEnZpF1jpj5xTO3M64FdInE/pGmVwiV2CoC2G9LpglxMt4dq/Y
         l29G5rcHvOVJJxwexgDoZareHy1SD4UI/UQARQUwtlhRwwzNHv44KB8r6MsllIfkAoxG
         R0KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746569; x=1797351369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=CXlJPWcFriitj9loEbAs7ULCqLImYVrqxWmX3WcsBRUvE2ZDP6V1k1cydTxTGzNJA8
         JpciTWC98AhNHgaIQhum9CufDcTMtJo5LY12QBnNDq3ZdDUpynFTPsGmMKJ+Mj3L1ZP+
         jPctOaXdXNdFfdMsC67g6SAKb/iB56H6JB9UhYMs+So6EQ2muwxiL4FtAjR9VfpsaDwX
         CLqEw4bXKeyjcToFMtdwS6OM2igPWLjEqBpYOblPz2b/MKUvf0xeST4f7DU4UehGE46l
         4Wye69vhUzHL/2vZMvBhmn7GdErkJWgVNgf7anSJsJ91X8uNx89BhPLyjgsvtPfLfMxq
         Dmmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746569; x=1797351369;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=U0QFpI2nnAO+mWZfYtm9p9k1zMRcKujzsL6sUfbqq+DSD2J332VgVHcKLU9nmvuEza
         fzjECtEGz1KkyvRh/TX8T3wvY6Rl39ZbSG3h52E/b9Jbv3kuvi1ZpB+zXu2Gh4JgfaWP
         xCve0Zw9KWeD2KWGRwAHcVQkcVqE8ptmEilPcQsusZE0XSesrmS3LTMzgygVBUGQ5PUL
         tzKREXZxVDLXcK6xzjoSCYMstgOzsGlWz9i9GnBp6CQS5aEbUysAMSXUjVIPw7gUQq4o
         vKgmtpjo+fsw7Bl3kECZ2sIxXgMy8YnjZkrVyvS99oZXfIoRU8DOs9skH3CxLnSwUU8Z
         yXBQ==
X-Forwarded-Encrypted: i=1; AL+hErGnY8jWxiVPH/hrMn37nbR43Z2GarF8dFo4Ydmust4n7mW9HL352XZZuT8akSCVgSCSuHsH15HwDeiAiDxJPiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3NbHixHglMIoEjwPSP/g+kEP3CbThz/rLEHVGNE0ulUhJxo9w
	JiZE3OXz6NLLbfCowJv0W1BD+5Lhq+9SbtTk2OsIX22/DrCnWt4bjXNQWC/TLHna+iwq0ItGFyK
	Ob5VxDRogmVZjNqWk899BH9VDGs+aRdg=
X-Gm-Gg: AZFdTZfxh2SpqJsIjAjSzo/TEDVbaVkrz8mnH9o+U+bEwfMHspSX/w7GQA0Mv2TRNmn
	IYGNjLQAEyQOMyvFB8o/2Hws0vledirX0Wc0whaiRNWfRQrEQmxt4buOdOWfMtSpFNRA/IsKaRw
	Wokg+tmEROLJKNfPxLn4IfoXrP6rzDhPJvbG/qDj1hxfxONiWnSnvQzuBx1Ag6XB5Hm2dbqN00d
	rDJf8leOA4lrS8nHpDCYKHNxWrhIr99toyDQMuzUB3LYsRp3NJPL5WE1V7QmXWAMl513kmHey1d
	3RnnMplLYHuQbVoP2bED1tCTpz3+DNekU+Wa0fhLqN85cefFgrc7o2kxVlMi+uXG8oabXB4WX/V
	NCwjJvqcgtRWFBktFZkVDMzCg4BHPPD++2bHGocSAfikMdgQfB+vnfehtlhDqzwVVh/Cv8SL8KT
	06cITbmLBl3oSZUDz3J7XMu0l+GQlDEOAzqIcSAjIAI/gKepa4s0F1Tlep
X-Received: by 2002:a05:690c:6606:b0:8b3:b01:74c3 with SMTP id
 00721157ae682-8b724e85348mr15554027b3.23.1796746569001; Tue, 08 Dec 2026
 08:16:09 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks>
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:15:56 -0500
X-Gm-Features: Aa3M54qVgaP7F-kRKH7mq2703WFfacQm9_zct4LgRrkOeq_3XxhwKG8s3oPv0KY
Message-ID: <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: Andre Eikmeyer <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andre,

On Tue, Dec 8, 2026 at 6:45=E2=80=AFAM Andre Eikmeyer <dev@deq.rocks> wrote=
:
>
> After ACPI S3 the Bluetooth function of the BCM4377 comes back without
> its firmware. Patch 2 probes it again after such a resume.
>
> When the previous controller is still being released, the re-probe
> registers the new one under another index, which runs into the probe
> return check fixed in patch 1. Patch 1 is a fix on its own and goes
> first.
>
> Because of a hardware erratum the driver keeps ASPM disabled on the
> whole link to the Wi-Fi and Bluetooth chip for as long as it is bound,
> which holds the CPU package at PC3. Patch 3 disables ASPM only while
> the firmware boots and restores it once the firmware runs, also after
> the re-probe from patch 2.
>
> The Wi-Fi function of the same chip needs the same after S3 and goes to
> linux-wireless in "wifi: brcmfmac: pcie: S3 suspend and resume on the
> T2 Mac chips".
>
> Tested on MacBookAir9,1 and MacBookPro15,4.
>
> Changes in v4:
> - Rebase on bluetooth-next
> - Patch 3: restore ASPM when the probe fails before the firmware runs,
>   keep Sven's Acked-by, the change only touches the error path
> - Patch 3: the commit message says only that the package no longer
>   stops at PC3
> - Add Raymond's Tested-by
>
> Changes in v3:
> - Rebase on bluetooth-next
> - Patch 1: shorter subject, add Sven's Reviewed-by from v1
> - Patch 3: add Sven's Acked-by
>
> Changes in v2:
> - Add patch 3, keep ASPM off only while the firmware boots
> - Patches 1 and 2 are unchanged
>
> v3: https://lore.kernel.org/all/20261127132501.262651-1-dev@deq.rocks/
> v2: https://lore.kernel.org/all/20261111120248.21062-1-dev@deq.rocks/
> v1: https://lore.kernel.org/all/20261107154839.89941-1-dev@deq.rocks/
>
> Andre Eikmeyer (3):
>   Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
>   Bluetooth: hci_bcm4377: probe again after a resume through firmware
>   Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
>
>  drivers/bluetooth/hci_bcm4377.c | 103 ++++++++++++++++++++++++++++----
>  1 file changed, 92 insertions(+), 11 deletions(-)
>
>
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> --
> 2.56.1

Sashiko flagged several problems with this set:

https://sashiko.dev/#/patchset/20261208114537.148960-1-dev%40deq.rocks

--=20
Luiz Augusto von Dentz
