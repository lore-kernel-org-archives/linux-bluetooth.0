Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424697;
	b=FQETHI4dMw2mmf/lT5H/ybvYQf5ECiCEp6yTtgdwC0ovyPPqgh/Fk4+MQCMz+Fojy5SR
	 mqllNgu0ReuBHqnp0FfzlYud0gzFSATbXTyZ1FiPkN3d/2P/uoY83rHGK1I8e9E4gW1Ha
	 dKNENK1pcpOtIer9DFcx+a6oRAranKbiv/b7pBWfl/zIiuxSdZUjVIxhKunj1KOKc8koM
	 dWHlmVSbwu83eXztrnsXGobuS7Z3IP9NKU2zRXXt69nyhkSdYMCr/jej7fFYz7OdoDTgm
	 vEKUZ+rpBwfDfF28COyCxDO7F2h/e3doGtzarL40+7L159X8Qkb7G+ndrJsn8ALvnwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T2Itzmsho729WWqVjC/2ICFW/zqelmJrJOKeI/q0elo=;
	b=Qn7mEuIFuV/HPa5vNABn70CFvPJhCNu8dAM5uesH7UmTIq0U/+oiLgesgW3S7I8MpkB1
	 dAMJ125WT9u5z9BFRizMne0lHpPMZdtDAZL/WZSPdWced/4KQ1iREsYDGPkdD7mpILS61
	 VKTq8DnSrtkOjKKD9LaSzzrZkeP+CUOpIZUaFYHyChYCODsiyfzmID3qC0H5YOoTMXXwn
	 szpJbutIzgogQv5qEGoK0AcpvpYkibmN8k6zzALX+ZnEV3caIW0dBm6K2lGxmFtSU8Tgb
	 Bb/18duU6juN62Ny83qxajjWrWkT93sbTAv/RR5qdAciaalGrgpY9XUJS4lo+st2SZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/ai0jlQ";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368CB606A685
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 02:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368CB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/ai0jlQ
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eafee7931so70290051cf.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798424696; x=1799029496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T2Itzmsho729WWqVjC/2ICFW/zqelmJrJOKeI/q0elo=;
        b=i/ai0jlQOmOYdXPbE5SXRH7ylNapMd//W9MY+x5PI+OviGGo796DjWUG7HmSGyU4IR
         c5n29L0N3HX9SNlCYNMbfupTuYOso4BMY9PV0jcgfnnk1j45nRxEZoVIi8aeiHxGTAHU
         X5txc1Kx0nhoImqbV9SDnWJxtOaiA2uJI4KXWT8b+qrYaChAhogPCtZN35+WCPIg+JwO
         5jkYLEy28K3Yy1Wiuhir6pB4stHjlHPPmSFUPhOetC59WSI2M1PcJkEptazUXUL/5Y0m
         090MFtyLQFYv4FQ+k6nVM3feOCPTxIauqKeSPC5OHQ+Vn+SRJBoYHfmb6ERFt++qQfkz
         h8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424696; x=1799029496;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2Itzmsho729WWqVjC/2ICFW/zqelmJrJOKeI/q0elo=;
        b=gtj4A9XKQcSw6axxbJPaJ3/iFI5qYxyfUPKSfjS8mf4nU3x1YrnDn9nFAUpDl8oN0w
         Uh+6FZ8ZerJPKh9UyFkgecBl3qpxapMj/6O/V9hEQVKLLdyv0i8XrVsBMCuX1Kr0I88O
         zAgvBK7J+0XoxmVN29bLt29v3WHq6OgZ14ltJFYNtpUX7GZyyG9CqfXer1wp9I/tgsR2
         Tgqnrb92jlp+m8uobgc6yMEVqCTas/n+ANqeAlKJ+SjMnPaWZfQJgVxULtW0iTmieDBV
         xhGnySIt3QSnxRuSbpBXWES/rFt0yyCNwbxnUqIOxLc6Ue9RXILg3KovENQin3udYtCs
         WroA==
X-Gm-Message-State: AB4q+uGV/hf2PACt4C83N3I6NIT3Ex0WjxYjNlcMU0NOk09RBMt2WlcS
	655v3J7hIfktajUd0W3oV4WsI4l/vO6VLw/QHbABga2cITs0v2rZXbKSLZfJVnwr
X-Gm-Gg: AZFdTZdypKXMTBIo8YkDcBykLoaYcgvn1D538dIDB3KhloNkaNi58HBefJ1aNJj5cnV
	eFIi+OdObx38KOGGEx4fNJiycFuV7TZiCM25gNACRHeSYrewmO79wiqmSkYGePwcLXIQo9uYWZY
	YfSbqzycOZ9du3klTxMGQMd4B/tunM+d1Jlmoht/o87otWTMaTT9p2XZhodlkaD+U1Qqqf6tQhg
	VFFyeiVMSYuZ/nQAdM9ADFb/EprdQq5XBHU+40qWp9Yr6I8+eSwSZ744qOG9jv0zBkUvYoOwPeJ
	i5ZMRdhtc3gUcP2303NfqgGp9bMD/wUqLzrhudykRUz1zA7d9wNybLg/4e8+soKfbp+CeqWAF51
	ULsr9udx3ou6wqLm1V81ns5ofZMw4lIrFRFTyDI7xgsZz3uqUOEsrp66XnhzCyjnY5ebMbN7FV+
	7iDv0k1L/cKIQzmpM41sfWD6iUglnotAm0Sa9jzdTsNjIV2zjUJUAmjlEHXxdiQce2NJMAzibiK
	MnGsFr+Hw2jT+e9BBKi4InUTqlegS7EnPrwP8xwwZfxNDKUsSopd8CuPJtCEyBHo6KGu/T29G+h
	QHOduh/vLh4qcS95fo9ZVY4e6mMtBkpSP1rcRZEkBzL7kmllSJjOWXTxQj/X6U4xHejo
X-Received: by 2002:ac8:5989:0:b0:560:50dc:669 with SMTP id d75a77b69052e-5608f4d7d86mr337649351cf.37.1798424696193;
        Sun, 27 Dec 2026 18:24:56 -0800 (PST)
Received: from MSI ([66.24.173.218])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm158019581cf.3.2026.12.27.18.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:24:55 -0800 (PST)
From: Michael Tokos <tokosm4@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Michael Tokos <tokosm4@gmail.com>
Subject: [PATCH] Bluetooth: hci_event: Prevent premature disconnect during legacy pairing
Date: Sun, 27 Dec 2026 21:24:07 -0500
Message-ID: <20261228022407.321896-1-tokosm4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A Link Key Notification may arrive before Connection Complete during
BR/EDR pairing. Calling `hci_conn_drop()` while the connection is still
pending can schedule immediate disconnect work.

This issue was observed when pairing a Zebra TC7-series (Android)
device with a Linux peripheral using a legacy pin. Attempts to
reproduce the failure using other Android devices were unsuccessful
during testing.

Commit 3d7a9d1c7ee251a04095d43eec5a3f4ff3f710a8 ("Bluetooth: Don't
trigger disconnect timeout for security mode 3 pairing") addresses
a similar issue by setting the disconnect timeout only when the
connection has reached the `BT_CONNECTED` state. In the case
of an ongoing pairing attempt, the successful/failed Connection
Complete event ensures appropriate timeout handling.

Apply the same approach to the Link Key Notification event handler
to avoid triggering premature disconnect work while the connection
is still pending.

Signed-off-by: Michael Tokos <tokosm4@gmail.com>
---
Tested on Linux 6.12 and latest master, both before and after
applying the patch.

With this change, the Zebra device successfully pairs with the
Linux peripheral.

 net/bluetooth/hci_event.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 31cbb4031b91..d68767a8baf3 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -5360,9 +5360,11 @@ static void hci_link_key_notify_evt(struct hci_dev *hdev, void *data,
 		goto unlock;
 	}
 
-	hci_conn_hold(conn);
-	conn->disc_timeout = HCI_DISCONN_TIMEOUT;
-	hci_conn_drop(conn);
+	if (conn->state == BT_CONNECTED) {
+		hci_conn_hold(conn);
+		conn->disc_timeout = HCI_DISCONN_TIMEOUT;
+		hci_conn_drop(conn);
+	}
 
 	set_bit(HCI_CONN_NEW_LINK_KEY, conn->flags);
 	conn_set_key(conn, ev->key_type, conn->pin_length);
-- 
2.53.0

