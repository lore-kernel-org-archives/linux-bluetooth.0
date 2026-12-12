Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113389;
	b=f/lPEKKGwFxXdLdxyuKyxkJ0878JFW9X+9Gu69eUAr5JAdAUx1bBqIzv/GWgT3Bfkdll
	 NgkWSNicTMkHrOpnpCsjaMSWvug3d5r2h6uvi++G7fcAnQKgvqiXL5u1qcxFGflJ5xxZh
	 dn6dGyv2c8RFVc+9QypIjdqvJMEaQh9TWxIVTYFHHOHYDsXXHA7DtZEdRN1u54vEZf7x1
	 iTCQCHcPdbOJZhWnHdBcQy+S8WfE1L45StoVb8W/znF8hJNdKDvONTC7icgwjS+FTEtYG
	 vtZ3Bv9lGHpC5QZ329Mmw7rCp2wqgsXFZErHCsWdPxl72mEJ1ueb2UDgxFoJ2NYfKmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113389;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=Bs5jxhTRMfLx3NtPtEySX2SRWGYgazBY6fFX0UtNxSk=;
	b=gWyFttZeV3FSXtQk7AHRUS5vX4qZpVajS1i7f7NXy4Ne17HQr7kXzxa9Qfgl14aO0Mkd
	 WbWEIWFMv+WJLTpI5PEtLdaLLf0sxovd0nbNKfQGhncale8+rhN89HY8IWYbuXQjrM7Q/
	 5xcxYmJFV0KDA+WXNpc60NP8uuceNfts2mxcYTHlM+JC4drU7FGjJfhVV6saa5DxemGSD
	 jH3gTDUPDvrS0cVQaPigMELLzPAoZbjXu/mRW+0wngM7owmbVYaTciYdkHN36MB2Dpt26
	 rNnE9sOWlPv1bckDMXb6xLS9a3qOZXDvLLHspGQ2ZJuapaAnxWav0GqdgToGP8oOzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.161
Received: from sxb1nlsmtp02-02.prod.sxb1.secureserver.net (sxb1nlsmtp02-02.prod.sxb1.secureserver.net [92.204.71.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D883606A325
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 22:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D883606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id cVGgxrVwVT3kIcVGgx8wEE; Sat, 12 Dec 2026 22:08:39 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=YpOa1IYX c=1 sm=1 tr=0 ts=6b1dc5e7
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-38Avk4fAAAA:8 a=jM8bWXZ8YRmHiTkHY-AA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id E932325F3;
	Sat, 12 Dec 2026 22:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797113318;
	bh=Bs5jxhTRMfLx3NtPtEySX2SRWGYgazBY6fFX0UtNxSk=; h=From:To:Subject;
	b=Qa0u1axmyfhe874RKzRv7SDkqsDdlsUtxTiYwvFf+tKqHZOK9lSmYpoAHSE/0xwS5
	 67oaPPg1dwXd5DCCf50epSwU+E1SvY3VUYDmrfqfZxpianHFNiw9jASmjD1+Htk4lF
	 WJp0ywgRaj7FJ+P69Bn0bTpI1nfRDrIy7bLOQGLId/7sujUXMGBrTYEvZmtK4q7m8J
	 44gnjKR1CUYaidDqsWkxM1WoCXt/CPC5DZoJrSxmYaDMbC4GLGhuTDz2le+hXORmgG
	 5j5FLbIipxuPM93TrqMfiYCBf9ZfPvxiM1WcPjSr0MtYszMwxIQTaoMJrGTjQT1cl7
	 aMO3jce7qALaQ==
Authentication-Results: 64.189.205.92.host.secureserver.net;
	spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=mo-e15-eos.fritz.box
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
From: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
Date: Sat, 12 Dec 2026 23:08:03 +0100
Message-ID: <20261212220803.571116-1-mo@mowerk.net>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfKXwndIT8VnvTlYfsZCqVKiobT7dd4E7uBOyCMTJfZrR7pXRJPzBRZAJnp/GDQK21zIw030fkf0JuBn57si/8i8TL6sCv8M/Z6NH0PapWfrADr7JNkKO
 SEXTJ3FqKXNY/F8DzTPJqewYmHSkTMR9FYAGBKy4mGgfAzSdTNITTrO/+mxUfbI43dO850S6WvlBSTxNjOtrwxRUC6CVD6VNE0Jk+LkC44prFArYD7PWonLR
 5D4k9EYc4di6f+N9fqr62IDViMPxvKjRq/0klzKdFwZYYkEFyAx6BTG9yzw92InRsFmV27cF8jLnwmkUTZzj8mOxz5CB4ACBQDQWn7NC+ZKzKcWIwOhsncPq
 1Gy2675HVFHDV7VaugqrRKh+U6EI7SrbdViH1vgac7kED5OBiMvN6jQUXwqlepY4c/qbmIPS91AV+sg58rhteJdDa+kopOuVfqWVvYwZWL4pvONP5G8=

On a WCN3950 (F(x)tec Pro1-X, SM6115) the firmware download after the
baudrate change fails now and then:

  Bluetooth: hci0: QCA TLV response size mismatch
  Bluetooth: hci0: QCA Failed to request file: qca/cmbtfw12.tlv (-84)

It happened in 5 of 9 boots that downloaded the firmware, and in 2 of 6
Bluetooth off/on cycles with a series that downloads it at every power
on. The controller answers the baudrate change command with a vendor
event. qca_set_speed() waits for that event and drops it only on some
SoCs; on the WCN3950 it arrives late and is taken as the response to
the last firmware segment.

Handle the WCN3950 like the WCN3990: drop the event in qca_recv_event()
and wait for it in qca_set_speed().

With the change, qca_set_speed() waits up to 100 ms for this event
and fails with "Failed to change controller baudrate" (-ETIMEDOUT) if
it does not come. In 20 of 20 Bluetooth power-ons, each with a
firmware download at 3.2 Mbaud, it never timed out and no download
failed, so the controller sends the event every time. Earlier runs
gave 10 of 10 off/on cycles, and 10 of 10 again after a reboot.

The problem was found and this change written with the help of an AI
coding assistant (Claude). I read the change back; it was tested on
my device.

Fixes: d5712c511cb3 ("Bluetooth: qca: add WCN3950 support")
Signed-off-by: Timo Könnecke <mo@mowerk.net>
Shuai Zhang posted the same change for the WCN3988:
https://lore.kernel.org/all/20261104095026.3414666-1-shuai.zhang@oss.qualcomm.com/
The two patches touch neighbouring lines.

Testing was done on a 7.4-rc5 based tree with the same two case lines
added; there the lists held WCN3988 (Shuai Zhang's patch) and WCN3990.
On bluetooth-next the patch was compile-tested (arm64, clang 23.1.5,
W=1, no warnings) but not run.

Disclosure: LLMGD-2 · origin O0 (an LLM assistant found the bug, wrote the fix and the commit message and ran the device tests during the author's Pro1-X port; author read it back and attests the test; not shown understood)
LLMGD: v0.3; assurance=A2; flags=T,R; origin={O0:.75,O1:.25}; origin_headline=O0; scope=linux@bluetooth-next:683a8aa7362c,code+messages; graded-by=claude-opus-5-5; retrieval=author-side

 drivers/bluetooth/hci_qca.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index f695fe3..7b4a5ac 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1531,6 +1531,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		}
 
 		switch (soc_type) {
+		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
 		case QCA_WCN6855:
@@ -1570,6 +1571,7 @@ error:
 		}
 
 		switch (soc_type) {
+		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
 		case QCA_WCN6855:

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.0
