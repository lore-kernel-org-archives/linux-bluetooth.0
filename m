Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921434;
	b=i8PhSMn2+S4R7UqZeV+LZir2ktSi+FucTbYCYuTZzVG8ttVDohGVnfv0UCbnFvGdx2Du
	 454NnB/nhAV2aP5JwJi314fkTKA1TpYjeZdwbSaDRKkKB/RcoyNwLh9Av2kjMos98gm3h
	 Pg01OTzAeNObJPdWNqBcOdOtIMlXbbCgxudLanWq0Ry8PWv0e7j0iSbYiS8SYwpJswogF
	 tsAWSl1vwSNaw0ua8uvKjE+x0eKb8ij4cuZ5PjsPYE/fWTNkI5zkMjXyI3D5fvNa48MAF
	 KUWfljrBJ2pbzPSBXrXiXcqTkZQn/6CpfEnUIE7jh244DRwX5wAeSR7O4rcOwIFxfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
	b=I+rHIJwc6RTRu5EVOjZF2/jL6iFg4o58JO0tXA0LHnBQ7W5TxVxmjmKCUXgjwJOf8Z3K
	 OIZAvZO/UdDt13UrOKk8o+pCHKEIaR8mRr46G+c+CqXr/IO0RZyJUk2wkoDRtqk5qndnu
	 s8iEFdZB3m5qaZaUOPP6GbqZgLrRgsWCrOzbaqbPbE4g3CCrCu+TMGAneVzF6Bjf0VXXL
	 BdLiv1PDyP+A5qSkX/ChN/eSiX72YCNlhUI8BoPJxjhwx5tFAhhmEvGiosg6Bj0M6EXyS
	 2k8AN1CEx4cmCEiBzP3UZWahD6EH7Gr+g4P81xt0G8n/Y9cfTqRU7XpvyNmyKykf0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFgT9kL7;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89425606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89425606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFgT9kL7
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f02470d653so247112e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921433; x=1797526233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=eFgT9kL7VfJsT9wyPAzYYd6DX6O8dON4ox592VEODXd54bVEH5TxI0QJAmYJKgLzG8
         aLZjSd4Smxj/eg4LYjVAg5BkojRFZs2CTtMvX/xNHB1SyveAZDf9nucMlQgUkroFvo/U
         AD0bKcQHclQ4UCeTFkM7GB+USNxGlRLaVRpnQs1O6udMV0xO5Sl+H2sFK5ZjbLEZVwKF
         p4p14BhiP9pTRSDORxmy774Dryyc7NK9Bjuc0C9nmdbHt+pyGzH9SJiKR3ATW8NW1smo
         3GtiEptg5HzGN30eSc2cT9ExdKwO6iNyB2PpbCdjRQomGuyXmDK5Y74DYFIcws9y9m2D
         YqWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921433; x=1797526233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=foYA4yjS04bc7Cv7C9fZvj4pnoN1cKEtBClwvXY+SYHdKbOQxxvUPICRiatxkKBBir
         0J2aR4w4ABc+EqQntnlyojrXG613Y3OXFFemsVsfhO6cwzmK/LmR7rMi0iBnEcrRu3bL
         K7+0Xi9t6NlIia0tHq4SwV8tJr35Qd/9xmReP53JDr7k8MNhUuH6w3UfSBdJibEwH5Cq
         0UYWw+UGpfvDv/BRIS0DNIJq+f2qcl2rSa0FqhuiwFme1EqMPuT18dsMcQqyS/Xtc+jR
         KMla3aFkBlycZps4WRlsO1SiRuH/zhwNjEhZ3QtFMs+RNANiu6v42MAwMODBG4o1Ir0G
         H1cA==
X-Gm-Message-State: AB4q+uEDQIhf86UnWRBvIf4hfi90P5wA1F+ez0e1hHbGh9fUymFdhSJh
	Nw0UusJfUBHVqIvvCcf/YhwtU77932aRfKYlVMQdWmAkA1vJxiQvREfIlloslxFs
X-Gm-Gg: AZFdTZe8Rsbt0LUVUqj6KTSu3wUoxGgQM+Frkj7sKoqwQZoo8SJIdABpiCmzWtAl/+n
	cOhnxag0f1mNJ3KfFv0yeSdxKO2WQ/rrsuZt9cv2/OOF9LM9Tb3xrQXBahbFFUK66flCUl0XTdK
	9vwj3F2M5QEhI81Bnm7ULdFFHY9I45pSlDeTLGwlTRWPKPKvgUkTwTh1feki+K6TPMnvQWcS8nW
	DJWitfDNXmdo6EraWVvael6Oqq+/qkIURKxsNzHtIQh4fd6Xm1YKV1GJa5LCIVfIkWUj9ZPVZ77
	RHakh3Z8EAXwW4m3Yk5dRm30IkHYlb5XRFnlzHp+CCHC7jh15Jrne0qt2KH1ZTlTSeKKwESGffg
	pmRgOsC/5KLJnjUhPaS+PSpLzG7Quzd0LtK0BMGUbgKXKE8ZCXNMasgEdqanqhzi4wgDpFCvYuT
	vjLztHtKNVj1D4CAdccTCG2fBB3lJ5CsEiwZ6/+k5AO1sXqqCRbZQiNYvNgwPi+9CTDWUbOZYdz
	w82qCpqgzvmFGaAO36q6o2FE6u8X1+zLoA3nvjij4McbkRChyiWL1RN7sdvQ1Jv0nq0NyEz50Ha
	fRo24TYPXoGHovZ77pqjnL+CrF51dXLfZr5mOj5HKCaSk59/zJHhM6ErQ1Vt9wKF11ssB/ntk9t
	Wdem5HKRUYSvxKCU7m04Hv8ge9WU1KxIGdS8cd/O96FT+Yh02XeZqvsc=
X-Received: by 2002:a05:6122:489b:b0:5f0:4f22:b3d3 with SMTP id 71dfb90a1353d-5f0533289femr3745093e0c.18.1796921433445;
        Thu, 10 Dec 2026 08:50:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 21/39] test: functional: add unicast with HID test
Date: Thu, 10 Dec 2026 11:49:45 -0500
Message-ID: <20261210165003.3579200-22-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

This adds test_bap_unicast_hog, checking an established CIS stream
stays active while the initiator scans for, pairs with and receives
reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 53 +++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 5d0cacff67f4..66930689c1de 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1778,3 +1778,56 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
     )
 
     acquire_all(initiator, transports, cis=2)
+
+
+#
+# Unicast stream while the initiator scans for and receives reports from
+# a HID device over LE
+#
+
+concurrent_host_config = host_config(
+    [
+        Bluetoothd(conf=BAP_CONF + "\n[GATT]\nExportClaimedServices = read-write\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+
+
+@concurrent_host_config
+def test_bap_unicast_hog(hosts):
+    from .test_hog import (
+        LOCAL_REPORT,
+        REPORTS,
+        enable_notifications,
+        expect_notification,
+        notify,
+    )
+    from .test_hog import pair_le as hog_pair_le
+    from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    left, right = expect_transports(initiator, configured=True)
+    acquire_all(initiator, [left, right], cis=2)
+
+    # While streaming, discover and pair the HID device, then receive
+    # its reports
+    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device.expect("Application registered", timeout=REPLY_TIMEOUT)
+    hog_pair_le(host0, initiator, host2, device)
+
+    enable_notifications(initiator, device, "2a4d", LOCAL_REPORT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(initiator) == report
+
+    # The stream is not disturbed
+    for path in (left, right):
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

