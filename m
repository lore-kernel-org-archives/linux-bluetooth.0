Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797195890;
	b=tVAdFUnwAKDyNfgj1u+axhgUrPX15F1llvH+ZYZ3J45kMlnhDCJKbmNF+Tkz8YOkKoNM
	 5/GCKrCARjKUbrvVu/Wo551OX8hMmgALqTdYAEH8TOmyRurpFyY+eW/B6CF724TJ7RtQ4
	 ZTki1npnsJ0i4Mj1ZyOszJkX9gRJ0ZXJQa1TAoS1VW+D0dDdNZAP6CM7q8LIJX8pJ/8TB
	 DiTfyOkgDHZ2aV519IJw2k97bHlRlwdWgL2KEjN9kiTWGutbo7hiUJHoxTwswZvwbjF5k
	 KCIvHnvFERzWtgp8v8XHhLOaU0EbV8C7b1MjdLkRAuMmCE7H5rQN9cECpf/ffk2SYoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0ot3kpcTCjbd5A5VBBVDG5et4RQLMW0U+BoQhbE37zo=;
	b=ZDaToIblAr8P/IWZ11E+HGk/UQxgzE/eHvx2RD9NpyA58PDZ5HzkT7Qln4enha1UqEvG
	 ONHR8h7wBzRtH1IXNOJIhmG9FnZHCKNGX9pDQ48pdIXKqH0f4EClRqUobcz7/VzekYvsi
	 CwhfJC8QNAzikETFCj2Mmv6C/rMjBAr+FPb62M1kF0shrX/9kpkXAPjebtMe6ZRZr0/Be
	 kfACADXzpTeJ23tpK0Xrdw4Q87nCXFSoZmsP5Y3mKXbqtTD9zeDkvqwB6t+tcR6ktdn67
	 bu/3nU0G881cyyuqKrREZids8F/Ndxv09si3LJgy8ZeIKmLlI0+Y+4DaOZuJkDHnpfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3H1CHP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E210606A31D;
	Sun, 13 Dec 2026 21:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3H1CHP2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797195890;
	b=ZQKux8qcQH8ahRcDWbR2qe/w6t5AWkC10WTQfXwGTJInLuh92+kKQ7U2QiAA8j/nMEuU
	 mWJ3U4PwTKmnTyfPaFQ+Q9txvKBK5dfXKwOuh5bgOmHL4+yan+5TUK9xrCFGRNblMqJVU
	 r+ePvjUOmx0ldIt3+T5H3O5TlOPz61tCGIulg6Y5gCHhTs7hzZqbLf8I7PbW/aWK/+iGm
	 /dzq4YQ1yTWowSKyipvoBVFW8NWGoS++KjA5bQEk6cl+Vx0e4yua0hkaMfZwq4NSEV8X7
	 QgolvuHrv2S84rsbBVspAaT4UsOg3lFwJfDVOwIsOzbX9VFQ52OGhQYOjJvI8immn1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797195890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0ot3kpcTCjbd5A5VBBVDG5et4RQLMW0U+BoQhbE37zo=;
	b=swgxYyO6/RNieZD+tERnOkoIbyaYaUwA+U6uuo4yfC74JKSZ3iy7AC8QoAHMcz2xczgu
	 PH7OXiXLLteEtSRLVUK6ZqljpC6/DSSO4YknZV7pTNUhCxfF0Mqh0PJbb+PTZrA0FmYoF
	 ysI00vGk5qC9tEskQqchspAlq/s3IhudO9pyu7XhyXIJwpEQ4HUaQXozJD/cdI1jfNbYC
	 hd0wlLhwps7HHTvbjMCZJPicSAHwZzEmvRfBEEaE7FHW34hydcupxLTuJ1bdbxoJX4wFJ
	 ZwS2oCiu3niL/nAMaoIdk5JADZ14j4A8YI0mwvb6iUBtF8jpDv54OBA+ySAKe9YaoFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9DAB1F00936;
	Sun, 13 Dec 2026 21:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797195890;
	bh=0ot3kpcTCjbd5A5VBBVDG5et4RQLMW0U+BoQhbE37zo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T3H1CHP2VkC6lIel9U0jQEuoHNhGnJYHPLjA2EzEX5Xygamp8JspUVdCX0ni9fyFQ
	 NaMyszYS1W7LEc0HVUBk/6U0hHFtcajD052QACPda6PaFP5HZA9j2Xv6OXBw8b8qT4
	 X/V2wGGDW1UsnoFCNd3tdZKlMytzv6Kjqj0gsXIhI1MHd95F1e+mQT596edYL41khT
	 OP4NNDzXp533U7xerVKQWzjdPSWwVlnzDQYpp4GbDBKm9nT8LAxdqFKkTkIKi4keqU
	 FRiBwcs580WKaSDkbhr1dxIj/fb0t+kSSh4wycXgfJMcutl+Ap0NxDfUgODZZZPLUw
	 b9M0f14cE9exw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29060536B9;
	Sun, 13 Dec 2026 21:04:49 +0000 (UTC)
From: Fernando Victor Oliveira de Araujo via B4 Relay <devnull+fernando.araujo.057.ufrn.edu.br@kernel.org>
Date: Sun, 13 Dec 2026 18:04:49 -0300
Subject: [PATCH] Bluetooth: btusb: Add URB_ZERO_PACKET quirk for AICSemi
 AIC8800D80
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aic8800-zlp-v1-1-0069d8d1fbb3@ufrn.edu.br>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDXpT0i5ili0NRgRpEWEuLti+
 S3euyCgJwxQJhd43CnQPEWINAHXm6lDRk00SC5zIYVihpzWnLNzXJjWhcpUlhtpLcRi8djS8d2
 q+nfY7IBufRdw3w/zj/lPbwAAAA==
X-Change-ID: 20261213-aic8800-zlp-88935356a2bb
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fernando Victor Oliveira de Araujo <fernando.araujo.057@ufrn.edu.br>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797195888; l=3181;
 i=fernando.araujo.057@ufrn.edu.br; s=20261213; h=from:subject:message-id;
 bh=1N3KGxVRliomvarQl2xepL+QsesQa1KSQPmg0ynSqn0=;
 b=mG9yTlBv8PgrJfZ+Iv4/59DF+wU+5lokX1wOvAMeuhkVW0B+0sXoVTiKumWph1XiejJwDLw2t
 L38lNBfG43hDFXoIVG6mmf9CbG8j/WQYui+3Eob4Uwxr74iSqQB3j7Z
X-Developer-Key: i=fernando.araujo.057@ufrn.edu.br; a=ed25519;
 pk=qMRb1km0b/WU6BH1mubObNpzaZEn/RfSTfV1pPW8MbM=
X-Endpoint-Received: by B4 Relay for
 fernando.araujo.057@ufrn.edu.br/20261213 with auth_id=1863
X-Original-From: Fernando Victor Oliveira de Araujo <fernando.araujo.057@ufrn.edu.br>
Reply-To: fernando.araujo.057@ufrn.edu.br
Content-Transfer-Encoding: 7bit

From: Fernando Victor Oliveira de Araujo <fernando.araujo.057@ufrn.edu.br>

The AICSemi AIC8800D80 USB Bluetooth controller (0xa69c:0x8d85, exposed
after the PCIe Wi-Fi driver loads firmware) uses generic class
0xe0/0x01/0x01 with a 512-byte High-Speed bulk OUT endpoint (0x04).

The controller requires a USB Zero Length Packet (ZLP) to terminate
bulk OUT ACL transfers whose length is an exact multiple of the 512-byte
wMaxPacketSize. Without URB_ZERO_PACKET, sustained variable-length ACL
traffic (such as A2DP AAC playback concurrent with a BR/EDR HID
controller) leaks ACL TX credits until the link stalls and drops:

  Bluetooth: hci0: link tx timeout
  Bluetooth: hci0: killing stalled connection 99:c4:fc:4a:56:55
  Bluetooth: hci0: hardware error 0x00

Add BTUSB_AICSEMI for 0xa69c:0x8d85 and set URB_ZERO_PACKET in
alloc_bulk_urb(), which eliminates the TX timeouts, stalled
connections, and hardware errors under concurrent A2DP AAC and HID
traffic.

T:  Bus=01 Lev=01 Prnt=01 Port=06 Cnt=04 Dev#=  6 Spd=480  MxCh= 0
D:  Ver= 2.00 Cls=e0(wlcon) Sub=01 Prot=01 MxPS=64 #Cfgs=  1
P:  Vendor=a69c ProdID=8d85 Rev=01.00
S:  Manufacturer=AICSemi
S:  Product=AIC 8800D80
S:  SerialNumber=20220103
C:  #Ifs= 2 Cfg#= 1 Atr=80 MxPwr=500mA
I:  If#= 0 Alt= 0 #EPs= 3 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=04(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=83(I) Atr=03(Int.) MxPS=  64 Ivl=125us
E:  Ad=84(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:  If#= 1 Alt= 0 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=05(O) Atr=01(Isoc) MxPS=   0 Ivl=1ms
E:  Ad=85(I) Atr=01(Isoc) MxPS=   0 Ivl=1ms

Signed-off-by: Fernando Victor Oliveira de Araujo <fernando.araujo.057@ufrn.edu.br>
---
 drivers/bluetooth/btusb_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c..64e33961b 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -70,6 +70,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_INTEL_NO_WBS_SUPPORT	BIT(26)
 #define BTUSB_ACTIONS_SEMI		BIT(27)
 #define BTUSB_BARROT			BIT(28)
+#define BTUSB_AICSEMI			BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
 
 static const struct usb_device_id btusb_table[] = {
@@ -947,6 +948,9 @@ static const struct usb_device_id quirks_table[] = {
 	/* Actions Semiconductor ATS2851 based devices */
 	{ USB_DEVICE(0x10d7, 0xb012), .driver_info = BTUSB_ACTIONS_SEMI },
 
+	/* AICSemi AIC8800D80 Bluetooth devices */
+	{ USB_DEVICE(0xa69c, 0x8d85), .driver_info = BTUSB_AICSEMI },
+
 	/* Silicon Wave based devices */
 	{ USB_DEVICE(0x0c10, 0x0000), .driver_info = BTUSB_SWAVE },
 
@@ -2300,6 +2304,9 @@ static struct urb *alloc_bulk_urb(struct hci_dev *hdev, struct sk_buff *skb)
 	usb_fill_bulk_urb(urb, data->udev, pipe,
 			  skb->data, skb->len, btusb_tx_complete, skb);
 
+	if (data->match_id->driver_info & BTUSB_AICSEMI)
+		urb->transfer_flags |= URB_ZERO_PACKET;
+
 	skb->dev = (void *)hdev;
 
 	return urb;

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261213-aic8800-zlp-88935356a2bb

Best regards,
--  
Fernando Victor Oliveira de Araujo <fernando.araujo.057@ufrn.edu.br>


