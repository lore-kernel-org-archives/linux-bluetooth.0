Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379884;
	b=etEFye3kpgjYmb+fRd03D4E+gZel+x7D7XgjdBC9UFZI0CHCgFMgMwxZPDK74xM+xzIE
	 4faX0xqa/cXlNr4/tC8feU43RWMRFvdXc7J1g7Z6kdeS8P/hZV2CZ9zfUtArdyjagv0u6
	 QW8Mu8zvsjHqbkxbpIsku+T/zWpV0DfqsL5Jy/j0XjWzGDEPz1+i/hmzMufnhW4s050JW
	 31kmetwQcNKwWDteRDprRTZH3048GXP20nsANooj7lrtj949WMMogRcWK0uClyx/ynPJv
	 I1X27qvV5af1nKsRrJ1ghIcd03ofek+81Wp48ICvDn4nX7e5uOYdUjur9NgF7P6gxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AZ5CQZGPrmrcgpNSw5VNAfYPN/8oUVFyY8L0g5TN1XQ=;
	b=UEwZ53VD5qfrmZNk7vhWDPc9H4Brd5orOD7qJoHFgPvVrCXz2b1V7E0q/8EYwwOm+JuY
	 FZvGr3YjY7EHk/kplebLcHUybQJDY0Pisw9bxzH/zQH0K1CAxCYMwE+Zg7uxcINEi/T1u
	 6FcAV1NVhuxn1WwjeD9cYDbn23aS6xUY4c48oaHfVhQEu3WsXC49iUWIIsqDZ1Jww2hyM
	 DeEJBEa/b5Cbk12jys5MGnHALKxAPuZxsE/79QgM2gF1sIll5JrTU/vm0Z3Oi528Tx1iR
	 kEgZnzm+FYdC5zApfZDeTuQRentFOkMylg7y4maVquJKcCHrinB12Q434IFlQ+OB1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwMIJT59;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4841C606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 13:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4841C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwMIJT59
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1d46385cc95so1439512c88.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 05:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379883; x=1798984683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZ5CQZGPrmrcgpNSw5VNAfYPN/8oUVFyY8L0g5TN1XQ=;
        b=MwMIJT59oofge0AIQq89xPcBET5uPWq5Gh9KLYHfSZOZaLMT8WJyqyy5RoZjI9wCyx
         i+BmeGOdAlykpJWDtqd8HWnYvnmd91R0+ca9OB5Obm+iQ8UGjF437yiMb11eWbi8zkql
         3cozgVuLFYEWYBOhCgXfb+XvYwB8NkWWxa/cCqTgAOEpFfuYnHrUvg7mUcFzNgCHEsHP
         9Ey2CxMIKAiVjq+GY9En7wxnOHtS7NOY8fJ4Ao5lTD4ld2N/cy/Hb/7MH+WJQlyVVIgA
         EfY/GA9hk7H9Pn3K7ssHRci15YZDwvTCa2bSQVdt1sM/VRP2qQr4GeQ00wQF+NrAdJt5
         3QIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379883; x=1798984683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZ5CQZGPrmrcgpNSw5VNAfYPN/8oUVFyY8L0g5TN1XQ=;
        b=NzT6xLo052y6VfBAo5mSaABJR+3/T67e7HQFFPmsKHUvhP2+3Y9bGC/JDxk0pj8O9Q
         ktggn8GUAtMzy+yOIzWxfgR2J5E1+oP/8COcsB7ndWSg7zSczStbc1k1NXeJtgRokpn/
         q81tMTsf9VmN4w2r+IoP6q9iXT1tthL/4+UkS1co+yNYKXnlGvyXvw6PKr9UaYRfe2eR
         H7g2piyl0OoXVMBsonwaEdK5QdBiXAcZT3EMah9G1OnVlpSqyOuCL+tNMXPFME+pm9VN
         TF1OvdvMqqUVVq+3+xKEQ1YHhbltLmC87INjX4DGZjL5DbwourBSMeIz5Kg/IL6SE2ye
         RRDw==
X-Gm-Message-State: AB4q+uHStZo+UpIP3mk4Ke0GzKzM0zGBXHNbeqpDPkpHK8NpA0eA0YFh
	pkhpHDxIuq+5wLvQXOyiUwlvVgX8O5JLk8FOm3nfzsRGPhmxW9whIR+a
X-Gm-Gg: AZFdTZcTxleM9v3RMSQ8JUjbEqHgFoPTpqwMALApSHxOw7GUkV0ZCAg33ieBMFNBfvu
	R5hq+RgaKAzyDlet9K9+7DnN1YQJ4Wwae1mIHg4sKXCqHY3NmAWYmkPE4UJBBfEAJP7M7UnBbIh
	JZnUsyGkeZCWwu0VpXF3Mx0mJCzMPUK/UTkHKS91noKABJX2HQn0QwtSSvEqiLJIJp32WnwMkYc
	UR2SuN5RJulUSBTEVb0gq/gZz8sdhtmEB3KgeslUHnOzA+Ljp9tY2vdV6jrDbO4Zrj4A82jCwJA
	kMajWhSW2R6Z2Yhb7rnvoVxDcWcJynPCmloxWGlKeVVUXXcCyoguLzur7zPzCewGyIuG8cGx6ZH
	iWae6ZpFS7QeeZTrw+7N61cM7ozyUGsI2xb8J7pkV5JeM/GfkmgvZi7t+4vCP0ZH5tE0IMCj2Sq
	pjzYRRY1VG6bHWCaTm8GnBLc1ZkvgueI5uUag65FniqCRMv7iCr/Na5qkdggSnMsyPj0WMtziov
	Oou+bk8e9DplVb3zUm5DIizAMFJJtuyJvkF3ozWfNtz4sJ2MNE8reZND14A4b/AcEO4FIpvVwYa
	ViyA+377igQBpXoae7fI2C9Jl130aLE74TkU7cstD/v5Dw==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr15275183c88.1.1798379883268;
        Sun, 27 Dec 2026 05:58:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm73142776c88.9.2026.12.27.05.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:58:02 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: virtio_bt: validate response length in virtbt_setup_realtek()
Date: Sun, 27 Dec 2026 20:57:57 +0700
Message-Id: <20261227135757.644886-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

virtbt_setup_realtek() sends the Realtek vendor command 0xfc6d (Read ROM
Version) and dereferences skb->data + 1 without checking skb->len. For
unknown/vendor opcodes, hci_cmd_complete_evt() only guarantees
skb->len >= 1, so a 1-byte Command Complete payload from the virtio
backend causes a 1-byte out-of-bounds read.

Check that skb->len is at least 2 before reading skb->data + 1, freeing
the skb and returning -EIO otherwise.

Fixes: afd2daa26c7a ("Bluetooth: Add support for virtio transport driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/bluetooth/virtio_bt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bluetooth/virtio_bt.c b/drivers/bluetooth/virtio_bt.c
index e29d14a1aafc..bbfe80efa9ac 100644
--- a/drivers/bluetooth/virtio_bt.c
+++ b/drivers/bluetooth/virtio_bt.c
@@ -181,6 +181,11 @@ static int virtbt_setup_realtek(struct hci_dev *hdev)
 	if (IS_ERR(skb))
 		return PTR_ERR(skb);
 
+	if (skb->len < 2) {
+		kfree_skb(skb);
+		return -EIO;
+	}
+
 	bt_dev_info(hdev, "ROM version %u", *((__u8 *) (skb->data + 1)));
 
 	kfree_skb(skb);
-- 
2.25.1

