Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894136;
	b=s/mB2TSG3PelikIeOZmFP/yg0lQH0uKT9BFeUhNb5IRr6dAy39MSBu/BpdOuVh9bIB4N
	 KhLilccqDV6T3LYPeQc1kqJTTLQntuMXBFhBQxGn7x42gqT9wyMgLnCBtuz1g9bu+c414
	 x727djBKVBk6zK7mPdXrYVi9gyyiIHLH7S8b7lVIaDYG4KaBWNnLBISSvwrWqrbH8df7h
	 /BWMMOUy1RcjlqP/MGG3lXGTdFm/XlX+lUnw4RFbi719VA9rx0r9Y1Ijhar5dix/vYnSu
	 6SsgyBZ8iZK/HR5F/vlqPmVPvtzRieO/wON0AEIStDSaWKAm1Aqss5/hLymMJKLoJiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
	b=J50UdLsaEDoqpxUETxQT3QdvpoUcDT7vCKvHo/jUFjIaPQ4CI0OrHBqPwzYDAtycS+Ro
	 xGKvuN42m0KJDTZlf6yMXajPSlMyb3DpzrmUosOlDusqn7qqxO21b7gD6ZYm8zOP01hlb
	 ZK2HQoyMUGhNWbY2VnUcvpUkNze8Uji2iFMjKGevEbtXEVZK9twiNtQ9zsGyP7vcSVMV0
	 SesGAxi4Oz4j/F8JXBCgcG51R4xh6rdg8iZeFqUh40D5t+4G+321FHUO/SoGmz0KbtZ3K
	 JluvXeRCrDMRUxJKly2IcMmakRdlKicIIzvSraJgsHCast9OBJbDt+7V/ICw83YSLaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdStqaNp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD47606A330
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 23:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD47606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdStqaNp
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so228915c88.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 15:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797894135; cv=none;
        d=google.com; s=arc-20260327;
        b=obNsmgqvb6bu6Go2yVWGdtQbCMjY03qVPRBbzxp4Bd49FQ1K5TGnCIM15Forihwtlk
         0d8YjLdRbxy5cKuWwiBirLR7mj7xIYaeUNpmiv0LCoybSNFbEBG9pwBmQvYuij+1R1ke
         iHjImkSBq3h1ocTxvSKOxIP3hF/NvFU5CrFGKHPafddOWv1a+UP9/erjZbHLO3KXNEYF
         g+fMsTTr1KKyJnLyllxRniOBwL2HMQqOq/xLTDN6BK8DCFcOba/cKm/9Jwt0WA9yAR4D
         /Tww07Vgjltq06N71O6XeCEe76uPSfjG37fbaTB5uLqwb2TbloFVkmtW/MeZqon3WWrS
         BgdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        fh=kVPaWipIslL9jaD+GemdFLerT5eMk+cNG8K3wP0flLs=;
        b=sbXJzZ3ictXNyeRrDLSvOyTEMOPrkf9MWMMVL0C8Xe8etOSybHvx8eOT0Yn8b0NdwS
         73Gjb5rgI34h8TmTbBwEX3gspnk/4vVARa/gUwPJZHLYW1SoKH3pa0/dzZNTzGnuauwZ
         Sp+sN0cfZpN8va5p7PJgLnq2XAM4wiPnzdp2iPbpoPvYrR/5z+fTzpCkAAwjL+018EDV
         WXoklxeyEbVpSYjQ+yY/ZFA+eCiXnpd52UjnHXYKYHwsG1mAj3E7rnSkRJhq2VutAHM1
         rLsG/ZJ2eP7XhaIK1vHEkO8wqiOvW+YJRdZBN9+3e8dtbCNwWk7Ko/CcbZZKd0yX6e33
         /Mcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894135; x=1798498935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        b=tdStqaNpZnAemaFVw2bibOGmpvxKMU+yMhg8Py4pJsXWi38HcYEUdzwMTVxiQAxvuE
         y1KUcKgPERID6KeO1mPlpD6znT/uVbmNWqeKQBEkTAq9LJHqECssBkE1NLTlYeKW2pvi
         Hr8FGCspAmOIFQtmZzIfTNRr9Vwei20O/Q/aC91n/7fLk4tgTQZx+piTxUsYsPMuEAx9
         1ERCiaxpYzAZnkgBhE5DKedwyyrbZkdyZbESt/i5KnFXiGNC7RJRJM8oLMvySy5cYp/9
         Oer58k8X8nb3HUaNaQpld0P7YxxpW5KPa+zkvAdR+WVyfyFenBA2FzYeDDTMqJG3Dppe
         MEWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894135; x=1798498935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        b=lZBXrlwGMuWuNZdXOPLq0y19WQ5IcoH9+uapptIY5xSBww15XXXWiQD+bKfdkFjnmU
         DGP59m9tIadealuCH3oxsC1uevVXneaEepKB1o3QX1+zkk/Zn2wCs/UMKxDjr9WTpoac
         Fl+/DlHCjSTH0s7OT85dS4jSp16uRh+LQwYMh3j1z//+kbowCrMabScp5gE1+2o8JCTO
         r/53VoNWKQNpqbKO0+jFLa7QqnKPIPt2blGKT4jpm+3qe8JBBdERJ93Fofq1QoS6kJzk
         sr5LgoBkysXJ/E8FKmNHV1qoetP00TrY//qZtApetinzONE18cwX+PovrfC7s1SMBgVL
         3MCg==
X-Forwarded-Encrypted: i=1; AL+hErEcee8ZTlB0MGcP/DfTFClTjkth0F929+aXoC4ijgFthYf3twLvkPFzQLRHvvYtit6WD07HtP8EzcXNmhEpPAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBVX7GtsCtH3e3mV19z8PnBEl3Qjw/WzcH2Ex+7NrFjPFZfPKr
	vZs/MwgDqsj6AYJX/jZLI30GWBORcL0rqI0SX7tPFDPtnRIf7TaTxeCG0s93JQMfTtVnhzEupH8
	PuOw9noMaMakKEOcd/u+h6Kq+P7CKVU4=
X-Gm-Gg: AZFdTZc5oZvj1ep7/KDJcIz3fhGk4fOXqfQzEToJUUEYlEHBvY5Q7kNSEkT9ASfGYFe
	eY440qsLHE6FSkF+AEfoD5ADGdZ+4ii/Nse0rFtpFDeebdga2rb3ewUdGg/nkqEpA1C8O1JSX6z
	mm6TuMsLycsjz7cBwadVsvIBVFThqCUxnXPK6BtTpodl6vODIL+cKhHpsVss1DmLk6aami6YrP/
	x0QKw20kBtdNBgOUyhHkgU5AQ4fbHalj1r3ktDW/o6L+tpnOKi9fNqCUexx9uZmfKfRH2Z/oKLQ
	bJCGJcSsQBS14ZTqd02vggptMwmtELva24Iwqb/G6chVKHNFcf64NBdw8eCqiN4pnGIiiKxboCS
	G3LcrTCH8EMdyBHWK57M6S4jH2h/39swpgbsaf7H36vsXvOAXxNveqT1N7EBduC0XU4iHhxnBXl
	qP9jhdH8N2l+xiNgA=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1c9b5bfb285mr87862c88.6.1797894135234; Mon, 21 Dec 2026
 15:02:15 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "jroose@gmail.com" <jroose@gmail.com>
Date: Mon, 21 Dec 2026 18:02:04 -0500
X-Gm-Features: Aa3M54qo_6AkioUKqK6ueBZiN4OEgdKi_1Ciu1yVbjApfyfS2kjF3T3x9Es0DzE
Message-ID: <CAAZKT5A4RDdvm20xsKiorQ5dZybf-WbnisHuDY0T9_8V4SaiBA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
To: gocoelho@gmail.com
Cc: ernesto.salvetti@tambosi.tn.it, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, marcel@holtmann.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[Disclaimer: This comment =E2=80=94 as well as the troubleshooting, runtime
workaround, and summary below =E2=80=94 was completely driven and written b=
y AI
(Gemini). I am not a kernel developer and have no idea what I'm doing
under the hood; I'm just some guy who bought four of the same Barrot Blueto=
oth
adapter from Amazon, threw Gemini at the problem until my Xbox
controllers worked,
and wanted to pass along the resulting notes in case they help.  Let me kno=
w if
there's some way I can help.]

Hi Ernesto, Guilherme, and linux-bluetooth maintainers,

I independently ran into and debugged these exact failures on two separate
Barrot 33fa:0010 ("USB2.0-BT", bcdDevice 88.91) Bluetooth 5.4 USB dongles:

  - Host 1: Ubuntu kernel 7.0.0-42-generic (x86_64), Barrot HCI 5.4 rev 0x2=
02
  - Host 2: Ubuntu kernel 7.0.0-44-generic (x86_64), Barrot HCI 5.4 rev 0x2=
04
  - BLE peer: Xbox Wireless Controller (045e:0b13, firmware v5.09)

I'm glad to see commit e11fc52c7a72 ("Bluetooth: btusb: Don't use LE Coded
PHY on Barrot 33fa:0010", PW_SID:1247207) was recently merged into
bluetooth-next to resolve the 4-second 0x2041 timeout and USB disconnect
loop.

However, I wanted to flag that patch [2/3] of Ernesto's earlier series
(PW_SID:1197748 =E2=80=94 "Bluetooth: hci_event: Don't drop LE link on busy=
 remote
features read") addresses a second, distinct failure that we also reproduce=
d
on 33fa:0010 and that does not appear to be merged yet:

1. Extended Scan / Extended Advertising interaction (0x2041 -> 0x203b/0x200=
b):
   - Like Ernesto reported in [1/3], when we initially worked around the
     0x2041 hang by setting HCI_QUIRK_BROKEN_EXT_SCAN, le_init2() still
     issued HCI_OP_LE_READ_NUM_SUPPORTED_ADV_SETS (0x203b), which caused
     subsequent Legacy LE Scan (0x200b) commands to fail with 0x0c
     (Command Disallowed / -16) per Core Spec Vol 4 Part E =C2=A73.1.1.
   - Commit e11fc52c7a72 avoids this for 33fa:0010 by keeping extended
     scanning active on LE 1M only (HCI_QUIRK_BROKEN_LE_CODED), though
     [1/3] still looks like a genuine spec-compliance fix for any adapter
     using HCI_QUIRK_BROKEN_EXT_SCAN.

2. LE Read Remote Used Features (0x2016) returning 0x3a (Controller Busy):
   - Immediately after LE Connection Complete, 33fa:0010 initiates an
     autonomous Link Layer exchange (e.g., LE Data Length Change) and
     rejects the host's immediate HCI_OP_LE_READ_REMOTE_FEATURES (0x2016)
     with Status: Controller Busy (0x3a).
   - Because hci_cs_le_read_remote_features() aborts the connection on
     0x3a, BLE pairing with the Xbox controller failed immediately with
     Status: Busy (0x0a).
   - Bypassing the immediate 0x2016 failure via a runtime kprobe workaround
     resolved the BLE pairing failure cleanly on both rev 0x202 and rev
     0x204 adapters.

(As a separate userspace/SMP note for anyone testing Xbox 045e:0b13 BLE
controllers specifically: with BlueZ's default Privacy=3Doff, the controlle=
r
also stays in rapid-blink pairing mode and drops the bond after ~60s unless
the host distributes IdKey/IRK in SMP Phase 3.)

Would it make sense to revive/rebase patch [2/3] (and [1/3] for general
HCI_QUIRK_BROKEN_EXT_SCAN spec compliance) on top of e11fc52c7a72? I bought
4 of these adapters from Amazon (at least two firmware revisions, 0x202 and
0x204), and I'm very willing to test patches or collect btmon traces on
them if it would be helpful.

Reference links:
  - Merged LE Coded PHY fix (PW_SID:1247207 / PR #1410):
    https://github.com/bluez/bluetooth-next/commit/e11fc52c7a728fabf130adcb=
8f87d002b5273477
  - Earlier 3-patch Barrot LE series (PW_SID:1197748 / PR #1035):
    https://patchwork.kernel.org/series/1197748/
  - Patch [2/3] (0x2016 Controller Busy):
    https://patchwork.kernel.org/project/bluetooth/patch/20261031-barrot-le=
-fixes-v1-v1-2-30e2089882bf@tambosi.tn.it/
