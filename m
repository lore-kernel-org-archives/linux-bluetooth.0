Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034602;
	b=eVzJcBcf/xPcC9b06Ooskoplvia3fjRDyjth0QsjLqOwstJLZMniqEs6uL1sISc49+AZ
	 c2iqU07fvp9u5XOMzxDjFJnvYT8SKpScVopI7+/YI/HkvkFypCNeia46lpBHNGgv3vYYI
	 ta6uPpzEHcUjflPPQlt3OK0WJdlNc7/rzrwBrh2babXKbLu4RwbQpZJs7oteW0XP+PbbN
	 KwHOx60XWcISjCAi5SZxjCJvOZJsGGYgkffnQg637KsMSCoP4eAGD51+xB4dyYon8pANm
	 B+mDrgZj4nb1KzdfvgJtAnpl88Ky5oDIMIDdcrU0L5kQdoU3arYfItZOD3vFw6Aq+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034602;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NOxM3WPeV70qQSYeEhOAEWGr88qJfLtbUmfWmz4U5pQ=;
	b=jHEQmq/JhFqS+JJ4ggd3nql4sOXcWO7kUf/RL4G62EOrkZiA2MB0DQYpnNJCILARdmxg
	 DjNoIbYvdy/yGjKwBUPcDrZsPJi+oNWa7FwlDt84Ud658nbaJmNWpTJWOZdhgEa3B8n7N
	 ozHxxfVzGXlr/AsjVt1GPeti9G4lSxfe68GBt+CyG6855Etb5vpq3fso/uO5PTghNxeG5
	 vy5vtpw7RJOQVgZtcPmStosDUqx4iu2l+FgzDRvv27RY9eur7sint1ByB5kaCo7EMhdnF
	 nAEPi7oJnWofTmgnqtwhDp/u4bg6Ea9yt0lftl1KbD8UAyr/xlohU04bmNzdeDilbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jg5lyEo4;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BCA606A31F;
	Wed, 23 Dec 2026 14:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jg5lyEo4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=NO
	xM3WPeV70qQSYeEhOAEWGr88qJfLtbUmfWmz4U5pQ=; b=Jg5lyEo4N03wyu4pGg
	Y1HGK2KrwtkG4J2D5x7VJs7itBn5iNBLRUFakdPogffwa2+MJKM2pEUSYWhCMOA3
	4xfkBCQzieQyXQi0Hm0czz+6s3DHJN7BjLKqNZDaHBW4dcrOqoG27liaAORnfi4X
	FZNR46KodAdzRc1GPthXj2bTQ=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBHJySK1Ctr9xkdQw--.65367S2;
	Wed, 23 Dec 2026 22:03:00 +0800 (CST)
From: Mingshu Liu <17868388227@163.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	byu@xidian.edu.cn,
	Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: [PATCH] Bluetooth: virtio_bt: check Realtek ROM version length
Date: Wed, 23 Dec 2026 22:02:46 +0800
Message-Id: <20261223140246.69574-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBHJySK1Ctr9xkdQw--.65367S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1kKFW8Jr13Ar15tw1xGrg_yoW8Ww4Dpa
	n3CF909ryDJr4xGw1rAF4F9F98A3WxZrW7Kryqva98uw45Jr48Jry0vFyYq3WUurZ3Zr4F
	ya1vqrW8ua1DZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jQyCLUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6RUA52sr1JUPZAAA3x

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtbt_setup_realtek() sends the Realtek vendor command 0xfc6d
(Read ROM Version) and prints skb->data[1] without checking
skb->len. A Command Complete that carries only the status byte
leaves that index past the received payload, so the driver reads
one byte beyond the response and prints it as the ROM version.

With vendor set to Realtek, a short Command Complete for opcode
0xfc6d that carries only the status byte still prints a ROM
version. The version byte is not present in the response. The
same path is present on mainline.

This mirrors the length check already used by
virtbt_setup_zephyr() in the same file: the virtio backend
controls skb->len, so the version is printed only when the
response actually contains that byte. A short reply skips the
print and setup continues.

Fixes: afd2daa26c7a ("Bluetooth: Add support for virtio transport driver")
Cc: Bin Yu <byu@xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
 drivers/bluetooth/virtio_bt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/virtio_bt.c b/drivers/bluetooth/virtio_bt.c
index e29d14a1aafc..84ff3b7c15e2 100644
--- a/drivers/bluetooth/virtio_bt.c
+++ b/drivers/bluetooth/virtio_bt.c
@@ -181,7 +181,9 @@ static int virtbt_setup_realtek(struct hci_dev *hdev)
 	if (IS_ERR(skb))
 		return PTR_ERR(skb);
 
-	bt_dev_info(hdev, "ROM version %u", *((__u8 *) (skb->data + 1)));
+	if (skb->len > 1)
+		bt_dev_info(hdev, "ROM version %u",
+			    *((__u8 *)(skb->data + 1)));
 
 	kfree_skb(skb);
 	return 0;
-- 
2.34.1

