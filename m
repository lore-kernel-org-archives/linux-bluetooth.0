Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797983813;
	b=uhaVUjyNUMYLOXRJqkb25sSkWZya0o9yOHVT0BAZRwOSjFmnaRdNnZbrVzi8Ygf23psg
	 SWbeMqfcixO/UHV/GiV9T7JVR9T0sytPS0o5S2QnFZZ7O5lqcihI+ET2xYL3QpFJUXPgK
	 gt48PAsqRFfa8UFhgayyYrMX2WNsh4yHfcf4khBsCzVOdI/gid98+CbEdk/37Ln9ny3d6
	 ExNqRX6Sj06uE2nc4bVpPuS61KvkwrtJfJEdtVOpqJoX6Zm22/5lUz07auZnvSMVhtM2v
	 yMZtTDuBAsSLq0ud6onnnWCJK+XXvMJc/eRlkkUE51l8nP9Lv9UQVTGCS6iOxnq9ubA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983813;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XrIHm8gSkUPNkwBRQN615axd/tOdQlqqwb/NOqdJzBs=;
	b=5MgeZZdIy/2GxxRrCihd7nTv3mXPt8T786rXaF2D43CZer+zBe9oDyrNKLP4YXV6LGBL
	 /6KpaRzFOchyw0wsH+evqEJXIYr7DbbP7rqIwLvNTxWIOPckJU7ApmGJaGDId3So7E2ri
	 bZ0YC28ishiI9vd9ibz6QN2U32DZPJmY3+8YMNkcj/KynKVU8mhlFfRJzysymq7qCdTe6
	 vH8snEJh2lvvzN7YQFb5sgoiBGYkRBSVZKj+kjeXDaXWZOgCRVqf9I7lJxH0YnBmmFO8G
	 01178y6YQWrjvSdKS6XTuXoP+2cq53zim9hFqZJoH8vSeXpW2bipufQDpc8pvVA8h0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPMbnGWx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49336606A31A;
	Tue, 22 Dec 2026 23:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPMbnGWx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797983812;
	b=VitJHGcPuQM7FOddtswA2jtMtdDJqk6pYh7iSNlhblX0EHqaUCh+/aPm5+dytQhiiwRD
	 TitAO1th3NyEEt+XVKy8QbEdG9n0pYEqA3hQ15yPKPS4HhgEC9vUoYw5Vtqkko5me5uml
	 5u3JN//9DTyEYs2ocTY9cZmSTwqzPyOuHyCXf0W1B7pJwzil47+DVSaT9VtYnv6w01BBE
	 oWhAHXgNxcjOSvBqBm0cwjc5Ah2B6dRMfL3EN/ccDlPutsrZP5ID1eSmiYM0CwaCgwc7B
	 wdBgsQGe6fFZWQLSQ7S6luFY3zrHVmay4ZtbAYZOfKNp6+FQAFJXANGOCZxhSFSQaug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983812;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XrIHm8gSkUPNkwBRQN615axd/tOdQlqqwb/NOqdJzBs=;
	b=oPDjjTz9PixZwjVY6/KfuNm7Jj1S5yxf1A1U1qzAZcKovQkbiY/VWOfUyWBWQPn+sLsA
	 Vb+AiJEqRZKeY65MU1DK9r5U2e0B06qTK7gbUK33u/HfNfRG8hliKLiggIzB4dOSyBRA1
	 6u3t8WcWdtaN3T2NOR0HIv1i5tdDpShaCJRGKfB3s8IF5Ej8qDQsBOXc7ztAYuwldJBAn
	 Zk89Cq8KXbYcyUufX6BWdn/ulPN6cQA3UVvhwHoaVHyYkZk6Jo5g427QXHbrDBkhs+UXQ
	 CV53WGdIkjLivugz6xW+dsjuL4IuEMRwQF/yS+zAU0f1BoGy4hGEJhJKiaA1ZX8zYsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5FF721F000D9;
	Tue, 22 Dec 2026 23:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983812;
	bh=XrIHm8gSkUPNkwBRQN615axd/tOdQlqqwb/NOqdJzBs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TPMbnGWx8NOl3UMqsD0T2LEulk01hgBFJQtaeVDmG4D6oY1pjxOKGBPI3geR6JtrK
	 0IvqaEsCNO/l7ih6EHsiLzo3MxV7+RGT6A/6KBkrwugxFpwGX4udbplsWOtw+Ife7T
	 VqYcNCf4D49PcBkfdEjwzju7DAjwY/BU9Ju9/gHoVf/xSsiU//5BqsIkxzaWWSX3n2
	 hinIprGuiNdVJ3RdCVN5O4K53ogVeszNUm5lz0SZZYrHj5cPYIxn049h/qwUNcYqdO
	 YVuatwTMv9T7TVBmtx/PNaUQjzasFHTECd4TBQz6I1xQQ9f07VSE8Fd5vWIhVP4Mas
	 uDyX/0FKXgEmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B85D056C19;
	Tue, 22 Dec 2026 23:56:51 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Tue, 22 Dec 2026 23:56:35 +0000
Subject: [PATCH] Bluetooth: btsdio: Do not bind to non-removable
 BCM4335/4339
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
Message-Id: <20261222-b4-btsdio-bcm4335-v1-1-150cc624a624@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOTQ6CMBCFr0K6dqJtAYlXIS46ZZQxsZhONRjC3
 WU0Lr+X97cYocwk5lQtJtOLhae0gd1VJo4hXQl42Ni4g2utcxawBiwy8AQY77X3DeCx6dqmI+u
 8M1vukenC87ezP/9YnnijWLRIHRiEAHNIcVRJcZ9oLvBfUdPIUqb81mfrun4AF2oYsKkAAAA=
X-Change-ID: 20261221-b4-btsdio-bcm4335-b758658e1232
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797983811; l=1797;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=r5Sw6qadUD3i2UP1tPqEycZbhOKjD0p2MEIrwo0+ygQ=;
 b=UzY8ljhjN33uFS4mQ8yjidc8cjbd5toGj3h2vavIE9q6H7oGqir9pKJw3knl7bjVLpYGI1Ih6
 Ssmp54+Ai72AoekkFXwGORnC7DpTx07enmKfC9LNbPalI/gLwkTXI2p
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The BCM4335/4339 exposes a Bluetooth Type-A function (function 3) on
its SDIO interface. On boards where the chip is soldered down, such as
the LG Nexus 5, Bluetooth is wired to a UART and handled by hci_uart;
the SDIO function is not used.

When btsdio binds to it, the system gets a second, non-working hci
device. btsdio has no PM callbacks either, so on suspend the MMC core
finds a non-removable card with a driver that cannot suspend:

  sdhci_msm f98a4900.mmc: missing suspend/resume ops for non-removable SDIO card

Skip the function for this chip, as is already done for the other
Broadcom chips that use a UART for Bluetooth.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an LG Nexus 5 (BCM4339, Bluetooth on the UART) with
next-20261221 plus the pending MSM8974 IOMMU series and other Nexus 5
fixes. Without this patch, btsdio registers a second hci device and every
suspend logs the message above. With it, only the UART device is
registered and the message is gone.
---
 drivers/bluetooth/btsdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btsdio.c b/drivers/bluetooth/btsdio.c
index a194fc85abfb..20c299a5851c 100644
--- a/drivers/bluetooth/btsdio.c
+++ b/drivers/bluetooth/btsdio.c
@@ -290,6 +290,7 @@ static int btsdio_probe(struct sdio_func *func,
 	if (func->vendor == SDIO_VENDOR_ID_BROADCOM &&
 	    !mmc_card_is_removable(func->card->host)) {
 		switch (func->device) {
+		case SDIO_DEVICE_ID_BROADCOM_4335_4339:
 		case SDIO_DEVICE_ID_BROADCOM_43341:
 		case SDIO_DEVICE_ID_BROADCOM_43430:
 		case SDIO_DEVICE_ID_BROADCOM_4345:

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261221-b4-btsdio-bcm4335-b758658e1232

Best regards,
--  
Erik Peterson <emcp@enser.io>


