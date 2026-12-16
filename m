Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390636;
	b=SHwNmBqqpOa28eU4ZTO2z8pnzMrhUeB5WpA3JLo1uQdC9iXcIXR0BR1kki+ae5Z13tRs
	 Rx0fZNFHI59+2qvOupFLHUsDLlfnhuufFl3fZf2db8P4sFug5GnEr2/b1qtrdwYSB9tgi
	 QR0PRkCQqnA+CJTuY0y2vVXFHw7CC570w/LUN5as0QCncYwe90dbb8uZhSHvXu2TlMhRc
	 Q6jZFwYwGoq8iIYJjhNwnz1jXxDltGpdUZVBhMu5SROy1lriOlcxxXrzcoZiZeyXyNsBl
	 HshCN41cV0yX4yrezgn7aQCrgcBlysLZwXFLl1uaiSoC69oJQ1cjxW70/X48rDv1mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390636;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=ahbjAaxuU/1DofPg3VXNeoR4wCwSw8S5zIBX3aYs2nA=;
	b=jtXRdlagXN7Cd8zN5UHV+A1m1pJmvkov5LCuOLgnUAIYb4LyK5xh3rzGwGouX3DJ0uQJ
	 DOm8HnszuXU7XWVBOVhK6OCfSRmSinp1ZJJhp++p0g1uGxOKXHWbkyCgmf7GZ0GPqgyu6
	 ib0e8gokkKffVJDbjnPIBnHeKWLfN7YuXLid9yd4o2Ql/fjCysD7eyOVHENME/oKSsyQO
	 qVj7y9odSb9Vs1pXXrnMHxNAKlY395SjLn2Al/d3n82IMX3UGTI2x2MhJhzxyvn4Ekn98
	 cwLGbJSypPzkVS7cd82m2AvblZzgyxjmbwItkYmJ87kOXiOxkAY+ZEIEVbKiCEEDw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vincentlarkin.com;
	spf=pass smtp.mailfrom=vincentlarkin.com;
	dkim=pass header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b="1/QFs87r";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=UCwQL4uf;
	arc=none smtp.remote-ip=167.104.49.167
Received: from sendmail-50.purelymail.com (sendmail-50.purelymail.com [167.104.49.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD47B606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 03:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD47B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=1/QFs87r;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=UCwQL4uf
DKIM-Signature: a=rsa-sha256; b=1/QFs87rtsTxooxbGNoBpNpUkNy1RUaL3+6eazaVGQ8uWhDZrzoKozVhSab7iwHt+ekG2NzFTUxgU2zk19KwdAbO2bBk13qoeYXTxlxqkA2eLdxSrpmYNrgCi60fvfaWi+M/StulauUjoh7adQqp4qgK7qTMg7uJuL8qHfwjL/cMnKzZkWcDuZB8SGkVPhcm6TDRvcHUrfjy6RxCWA/mnylrdAvw7R2x2YpNCjnoYfZtoKdK8xllzoXLfXwCYvxWkAOTZd7gV+EzrM2u+IABWLk9qn8Ny9A4WQxz3UD0Iiqiib8VSfn/hg5eAkuoWMCCQ0XwhDkEwwMirjvXuGRxUA==; s=purelymail2; d=vincentlarkin.com; v=1; bh=s8uZSxqJfXsX3t5Y1W/ZEqROqU/Wo6zW2WVnycnFIyg=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=UCwQL4ufgbj2LX89agWKiHkHog1AR71shJO7IcSVGUpgPFHU46oGepVm5sYb3fFYiWtDgKjg0qPc9MFXabay7i5z7Iw3cp2YqFJE3tXr1+OITWlPLZDwF7oihtMiEV/+JZubA5a7V6jgrVmVuZpUlfQBeSb+YBQFYYwb7EzWii+lysRumjDDJoes/rd50tY6rOBI4lnlcCbpgjGS3jCwvSKNl/yJmyluin7KgSoXq8crilPsjMMEiT1BJY+Wq+31fQgUGmB+m0dX8fvdgYJ2OFekaLgj71q8KqojEA5NMnuUqtfOpZkqLzhZOYKxDEpSnOdxf8nFnmh2SVcT5OJm+A==; s=purelymail2; d=purelymail.com; v=1; bh=s8uZSxqJfXsX3t5Y1W/ZEqROqU/Wo6zW2WVnycnFIyg=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 378115:29859:null:purelymail
X-Pm-Original-To: linux-bluetooth@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -635454263;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 16 Dec 2026 03:10:23 +0000 (UTC)
From: Vincent Larkin <vincent@vincentlarkin.com>
To: luiz.dentz@gmail.com,
	marcel@holtmann.org
Cc: linux-bluetooth@vger.kernel.org,
	dfrancio@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851
Date: Tue, 15 Dec 2026 21:10:14 -0600
Message-ID: <20261216031016.26470-1-vincent@vincentlarkin.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

The Actions Semiconductor ATS2851 (USB 10d7:b012) sets the LL Privacy
bit in its LE features, but address resolution doesn't work. With a
bonded peer's IRK in the resolving list and address resolution enabled,
the controller still reports the peer's advertisements with the raw
resolvable private address (address type 0x01), never with the identity
address. When the peer's IRK is in the resolving list, the host connects
to the identity address and expects the controller to match it, so a
bonded device that advertises from RPAs, like a phone, can't reconnect.

The controller also lists LE Set Privacy Mode as supported but rejects
it with Unknown HCI Command, so every passive scan update logs:

  Bluetooth: hci1: Opcode 0x204e failed: -56
  Bluetooth: hci1: Unable to set privacy mode: -56

Both problems started with commit e209e5ccc5ac ("Bluetooth: MGMT: Mark
LL Privacy as stable"), which made the kernel use LL Privacy whenever a
controller claims it.

Set HCI_QUIRK_BROKEN_LL_PRIVACY for the ATS2851 so the resolving list
and LE Set Privacy Mode aren't used, and the host resolves RPAs itself.

Tested on 7.3.8 with "Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY"
applied: an Xbox Wireless Controller reconnects and works as a gamepad,
and the errors above are gone. An earlier test build with the same
ll_privacy_capable() change also reconnected a phone that advertises
from RPAs.

Fixes: e209e5ccc5ac ("Bluetooth: MGMT: Mark LL Privacy as stable")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
---

Notes:
    Final analysis and test scripts drafted with Claude (claude-opus-5-5).
   =20
    This depends on "[PATCH 1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY=
"
    from Diego Francio, which is not in bluetooth-next yet:
    https://lore.kernel.org/linux-bluetooth/20261027164359.460369-2-dfranci=
o@gmail.com/

 drivers/bluetooth/btusb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.=
c
index 1390dbd09..7c6de034a 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4757,6 +4757,7 @@ static int btusb_probe(struct usb_interface *intf,
 =09=09hci_set_quirk(hdev, HCI_QUIRK_BROKEN_READ_ENC_KEY_SIZE);
 =09=09hci_set_quirk(hdev, HCI_QUIRK_BROKEN_EXT_CREATE_CONN);
 =09=09hci_set_quirk(hdev, HCI_QUIRK_BROKEN_WRITE_AUTH_PAYLOAD_TIMEOUT);
+=09=09hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LL_PRIVACY);
 =09}
=20
 =09if (!reset)
--=20
2.56.1

