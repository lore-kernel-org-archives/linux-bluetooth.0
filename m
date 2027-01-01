Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809930;
	b=HphgmPLADt3zuOBtT+R0tnVrqdOU7ueHs8jr6jf5X7gQ2xThtphbZB5O7AXGsLtUO0MD
	 B5jQU4EEX9S7G+uMV0mv4cUlcqKE8wAyDRX4h/97BwttSncyr1c1IrqyzYKa79pytPTQS
	 RRiZR1KI45Njd03qyoFgNeQrMmohuF6fGPKJuC/sfiiPvT9BPDUrzsbTkzIWXrWloBCgL
	 XYpbdWEDA6k2N7vPPMdFMWsMyPLzPjHRBjcIBP0ywBlnq6rGgXRpFsAoh0QrKTpbg1t++
	 yGzD1kjDyoSpvZlzRq+PHY9aASxtocWoEyE5erU9Lldx2PWVJJAqLrXUHlPX8iLkc6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mkBcHFnO3V2cwxFD5rdZaNsKGnTaMaF9J25+2nMrsxo=;
	b=GdnMtpRXoDqzluRVf62CuTGfQULHI4ykoNrQydlQUOBoJdIUtBjDsbIVOzy5TxdeuHOs
	 DE6uP98/BwSgmCT9nnvuxFVdgZqSQ16qSCjYZtm/5eJsq4EbwedsgUsE6d6vZBMqCUqpY
	 EdPAFVzgMK8vOViQfrtwznFuHa5zhkB4sKiqQegIIRbzBUlnvEnMQjuUH4GeIqSDlfCLO
	 Ncjlekc4WqxhEjig8IL2D/C+1psTR/tMNW1SYWhyuDITxKKfLoj0cwvMxEwqNnpy/eexY
	 Tmv0seqzbbbv+7m0Lj12Z9wdhHAkDQpEJ10/jrZEJP35yUlXOVIcPfkSGhwcf3E4e2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al8t2SXA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7718A606A687
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 13:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7718A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al8t2SXA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efb90d8790so5585682f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 05:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798809929; x=1799414729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkBcHFnO3V2cwxFD5rdZaNsKGnTaMaF9J25+2nMrsxo=;
        b=Al8t2SXAsxeK3NErvcxkeQGA+CLY4sgYLUdCVUVcYEuMfq+NzJalvGtAI3qFu7fHmt
         OL6DKENykr6RFjx0O+yPh81Jjs+aPAVTeNiLbUKwsW3lp8bJhmUDmMeXTNt6/2LM5X74
         dILuWEDaE2Hkvu+CH6MStdk3zM2n6ZY057sOYG4qtL2F4Je/U9kp5LyqlBszqqK1h5EJ
         6KcO22+Yn73+TRQ2VdJMUsQuNH+h9bEm0JIONX/XzZXLhIwbHIJ45AjFjmPDbU3UvrJF
         5F4hiqCTaRuNXt0kmx3MHop49xwbgEEikjsJ6drfqkgdO0CP/a7pWOdA3QwuQZa8H70m
         mWlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798809929; x=1799414729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mkBcHFnO3V2cwxFD5rdZaNsKGnTaMaF9J25+2nMrsxo=;
        b=fcXt6GatZRa0iaKkS89J3ZyZmTheJ1PnLssFl9BRQIjoCR0NHkqoPg0/s+rBXrjeyk
         PyqRm2KJBttTtoZBg1kybkMMlg+Jq1sVqsUwUgthLuhn9I8dBTJ7ZeiT4qiF5HggNI6s
         mohpQLciiadrh6WMYBOQptywSdiKVlr2rJwcWdM1Bd/DzOlmwKPXAqPmalDhwqDAvduO
         JLrkJINnR8H1auAz/r5Z55CWdhnMC3nc9aJAMJZP2HDxZ9vJ6EdGi9BhIt+pUGmq4y9H
         9RYSuBAhm1S/HzWsy89vCGk2SrUkpDqHm19TO9dc1BtgI0kRwbfUAk3P06mFvyUFAr48
         YVKQ==
X-Gm-Message-State: AB4q+uHT99qDqfucB/X9sjRszoMHns6IFNljp1kKvAO00xpddWSv7YnW
	BYjDvonsunRwsV6nNQUw9FfB9yztXv72MKhlW6uvZQwFNJAI/7rFwlBuEReW5Q==
X-Gm-Gg: AZFdTZeyf6iDyPGZvJNlmp6NEgPFAbETI9T/1bJIjNd0jLBQxCMMUANQ24ij2AJIDKK
	lIQlCUVi3xDWMe7ZcUeD1lWMMoJHgcIHYdh7bBpiPPQgnszHD7pXP0wgK0Q6IWggo94ybwd2tZK
	LU/FtTLP8XmMU61RNZe5E2AzSx5LcRGEVTXinjNrB655bhPsAKTXR+4n5kq3ljSchAm2winffYI
	LM2KFLUNAWBdPv68aScFzJU9GZ57r/X3+HYeHUGFFO3a5vABaBkmUCKVrF8QGeJp9fvrN8gMU3G
	a4peOSa0jYUZ+jo6hOQ9mhOP6eXfESgfUYc643AzEeJ8YjvPbIz/ldjpaJuVivKun6sco6t+x7e
	ou7cW87EDdtRsilSZ44g2LFd8zD8qxH0Sk2jCbf9VrGZ3aKi2qdWNWWJ3kpngdRKm6M8DMvBygo
	Gq04w28m09GXAUBiDo4nYOFWDBqgfW5UkOzi5a6sB+z2O0x4QuKMJATBTkqpwWWbEkfRSBlF1zV
	JVQv2t5dEKr2fq/DYIVhHZTxgJOPn2J1vRLHcvLWjDrN/da84bmzXwJy88J2Wf91GUDy8M+DeaX
	+kqQZbRY96lpsHmKKs53zOQ2D0lnlgmsrndZU6F0xp5cwMszfIQEq4UivdAE7dS0jMwfXXR1ubj
	KdMrBQxp+5DeoSGdawoAxVA==
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id ffacd0b85a97d-4f157681706mr37260865f8f.39.1798809928625;
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
Received: from ideapad-amd-linux ([178.99.251.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm59104780f8f.55.2027.01.01.05.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH bluetooth-next v2 1/2] Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
Date: Fri,  1 Jan 2027 14:23:39 +0100
Message-ID: <20270101132340.340272-2-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101132340.340272-1-jacopolabardi@gmail.com>
References: <20270101132340.340272-1-jacopolabardi@gmail.com>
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

A controller may report Unsupported LMP Parameter Value for both
transparent eSCO settings. The synchronous connection complete handler
asks hci_setup_sync() for another setting and leaves the connection
pending if a retry was queued.

For enhanced setup we only discover that the list is exhausted inside
the queued work. No HCI command is sent and the destroy callback only
drops the reference. The waiting socket has to time out. Legacy setup
already returns false on exhaustion.

Check the number of attempts against the selected table before
queueing another enhanced setup. Return false on exhaustion so the
event handler completes the failed connection. Leave parameter
selection and the legacy setup path unchanged.

With vhci, reject T2 and T1 with completion status 0x20. A blocking
SCO connect with a two-second send timeout previously waited for that
timeout. It now fails with EOPNOTSUPP after the second completion, as
it does on the legacy path. This is reproducible with
BT_VOICE_TRANSPARENT and the standard mSBC settings.

On both bluetooth and bluetooth-next, 21 of 79 virtual controller
cases exceeded 1.15 seconds before the change and none did afterwards.

The change, virtual controller reproducer and changelog were
generated with automated assistance to investigate retry exhaustion
and compare both setup paths in QEMU.

Fixes: e07a06b4eb41 ("Bluetooth: Convert SCO configure_datapath to hci_sync")
Signed-off-by: Jacopo Labardi <jacopolabardi@gmail.com>
---
 net/bluetooth/hci_conn.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 1556cc3a2..47bffb3b7 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -484,6 +484,21 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 	struct conn_handle_t *conn_handle;
 
 	if (enhanced_sync_conn_capable(conn->hdev)) {
+		unsigned int count;
+
+		/* Queuing work tells the caller to wait for another HCI
+		 * completion. There won't be one if the table is exhausted.
+		 */
+		if (conn->codec.id != BT_CODEC_CVSD)
+			count = ARRAY_SIZE(esco_param_msbc);
+		else if (conn->parent && lmp_esco_capable(conn->parent))
+			count = ARRAY_SIZE(esco_param_cvsd);
+		else
+			count = ARRAY_SIZE(sco_param_cvsd);
+
+		if (conn->attempt >= count)
+			return false;
+
 		conn_handle = kzalloc_obj(*conn_handle);
 
 		if (!conn_handle)
