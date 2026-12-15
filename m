Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359362;
	b=xfsvVMxtcxgJfFY1NABUMQZJ/bOt3lOs6NBzlWEfQD5IruinH8BU2WorVwxWnVkvPoKP
	 f7X9AVLozZ7w++Aqi4Sx7PWACPewoHi+oE41vjxhpx8dMJA5c0g0QXuUOzk7VBGO5/qLu
	 VKZpR67FQ+YN9RvqMu4Vsy51JATr1Yi7eOX7SN8GuH7zuy6FgMptnEF3XGQHw8QcDKYHM
	 DjSfrm5pZZnr2VunAxPg/xPW6CmHLg3PRGH9k5u2vG/yU1n66eGISnwTs9ya6mJOb5D5/
	 SuTP6c+MYz1Jc8oVgbjQu+RzXlYWidVvR+br3GudR8YNzKcKFDSDtWS2uOHnDxDQ8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359362;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5YFnkpH51XiCEjPu6poKudJ0toHZXU8baukUufqOcyo=;
	b=MNhIxNb1q3ayKgVgMfSHfCnf78x2PcMqOIOk7bqhTfJsyNV2e17GF4siE/eUKRjH7oH+
	 vv/GIJSMhkOXceasesbcnTl/80IQUvKqjf8ShVznb8gH5KpGG9dugUdkYiPpLXERvOdgi
	 cqmg63uhdEnjT9t+aLyNdu7Ft7oOmqj5YLhrC/A5F+eADblBR4BBE8A/M5x9K0a60mXQd
	 I58Y7GSvg6UHEMZZG8pw9MXcSFlZflW9R4KxJ2vNcdJqTbmms/1nVkAlEJG2TYqLEED/q
	 sESOm66+chixXJpDwlAFb+TvBmIXs0/5+VxHpjzzq/toMHKyVL1hxAtMfLtnCpKtm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DJhMa3Te;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA790606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA790606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DJhMa3Te
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797359350; x=1797618550;
	bh=5YFnkpH51XiCEjPu6poKudJ0toHZXU8baukUufqOcyo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DJhMa3TenHE5aF29LmC4dmkrgHUnUBI9df3q0I6wvnBaHhuq/LLeUUBg4i/yKXU2V
	 kIRXyC6NfBDRt/vM5dU5QWTQdC+hRO/KPHTOuJTF4LTWMK65cXk6zUWewoeS7Z5qci
	 dzOWWCvNsk9RYwQI8rDNxgR8z3cKnxC/dBntZRgefKT3zzP1uVhNFg54U6PaTFI//y
	 aOmFIB19T4UJDO3E8+OQ5lESe/X1UCkwyOFU8wJjhcDTRHhFMnQtscrmAGkVEfjxO6
	 pJxdAB/DDafu1M4ZDlNXUd5kjU/JoIshgd40cSwt7q7L15CDOEiSMfKlrHJkdOTg2z
	 ZbOnokRPL3N0g==
Date: Tue, 15 Dec 2026 18:28:58 +0000
To: "luiz.dentz@gmail.com" <luiz.dentz@gmail.com>
From: mobrodykares <mobrodykares@protonmail.com>
Cc: "simongomezarango123@gmail.com" <simongomezarango123@gmail.com>, "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, "marcel@holtmann.org" <marcel@holtmann.org>, "kiran.k@intel.com" <kiran.k@intel.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168
Message-ID: <UhFshYvLy86lUjSIv3-IkBg5cindK-vdX0Tj_j1_bYrt-KpnHS32hDgunkm4eAeiu7ZaO4usW8kFo2LUDlJB9b6chIiju2cPrkOmqDBhA_Y=@protonmail.com>
Feedback-ID: 43179369:user:proton
X-Pm-Message-ID: b15d27a1d7fb07859560b36f56b00dc959a86c49
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

In reply to:
https://lore.kernel.org/linux-bluetooth/CABBYNZKsR8ycvJtyGhGGPQ_enNr2pMTh-b=
tB8szB+vNd6JX_HA@mail.gmail.com/

Hi Luiz, Simon,

I have the same Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x
revision 5.0 build 25 week 20 2015) and can add one data point about
the root cause.

> The transport unit sizes are already 0 here, so commit
> 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for
> HCI data path") does not help this controller.

On my machine this controller does accept Enhanced Setup Synchronous
Connection on kernels without 3efdadae3a25, so for me it is a
regression introduced by that commit rather than a long-standing issue.

Good: 7.3.6, 6.18.65
Bad:  7.3.7, 7.3.8, 6.18.66, 6.18.67
(bisected with btrfs snapshots; same headset, same userspace)

btmon, CVSD over HCI data path. The two 59-byte commands are identical
except for the transport unit size fields:

  7.3.6: ... 02 02 00 00 00 00 10 10 0a 00 80 03 01
  7.3.8: ... 02 02 00 00 00 00 00 00 0a 00 80 03 01

7.3.6 (unit size 16):
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
        Status: Success (0x00)
  > HCI Event: Synchronous Connect Complete (0x2c) plen 17
        Status: Success (0x00)
        Link type: eSCO (0x02)
        Air mode: CVSD (0x02)
  followed by normal SCO RX/TX traffic

7.3.8 (unit size 0):
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
        Status: Invalid HCI Command Parameters (0x12)
  no SCO link, no SCO data

So the Fixes: tag may be better pointed at 3efdadae3a25, which would
matter for which stable branches pick up the fix. Keeping a unit size
of 16 for these legacy-ROM controllers might also be an option,
alongside falling back to the legacy command as the quirk does.

Happy to test a v2 (e.g. the INTEL_ROM_LEGACY_NO_WBS_SUPPORT based
approach) on this hardware and send a Tested-by. Full btmon captures
from both kernels are available if useful.

Regards,

John
