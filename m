Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927392;
	b=i3QsLSM6bZ1szbVYEObhcNLn5vU7+O53qpTF4VEmVbACIC45OI9s2fOc2d9HQJyHy0cR
	 j05paJfxIxUIpCbtlZlGVrVWPW4bia3LKoVJUdNclM9TZDLDMdSv6jd9lZaKWsQkveclc
	 o2McHUGGGGEfM25qpMd2xNkwlCD3A01GKcwjsO2T3tbBjf93NVpn4NDTycMC5jUqtR5K7
	 Wx916AZoSskSNOnozKUv7RdrWIMr1D7Bd2M3wOTBGU0EtrDVZnu3DZPHRgmUshK+tGcGO
	 j3Xd+SGlUF6BOLHG7ZXOIqtx5GVHFwHLCnTOBYDWBR1IZorftvfQSBUiswX99GT5jeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=NofBkxmOO/jaQ+MoP0DQXE3D+E20KMf+UOqCNwoGsY8pVkIXljzqfyCz3BJ3j4QNJZmj
	 dp4Z8EiWSU0p1Pm7YIlQESRA7yzsh2q4VX9ufR163Y8HoS4UgE4DEWhhtgDHqTeoRATxZ
	 +CxFznTs/72S3jDgSMw3W1p8PGMuzaY9tZAWKy0C0vLS1LH8XDEROc03GBsU8GSdYh9wQ
	 5W3ov3ClT8Rt+/gTRXCzBG3sgmwo3yQ8L/OsMR8AoFtKXAEzTxtyVUPzgI+VFNEyJvz89
	 4LtPHQ/EoWXiFWmIE2QtiX8bgROsd30BunaH4ARc6MKATgB6h34HtqdP3gWhxproYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxF2Cu02;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930A3606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930A3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxF2Cu02
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99f22e15866so4792241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927391; x=1797532191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=hxF2Cu02EgbgMvNOqOmgbbbE3lIe5JokCZ34tgHa7TX5Pw/W7kVs8sCtX4QckHcv+N
         3+LBufTYDA0poluNEiRdGbKcqAgXaIwU5VWxbl4yYJ5aBaeICgqLUbHvSzXNXOyNYmFd
         6tR4zO5cS8nWa7wOBiD/JEMcNBOQGB5xlBETphwVKF50ianakWRtmRPzUkAfAx92Bk6d
         lFm4UJp9wF7etLi1/RtqP1PgwhH4jlO1BJfSb/aIua9UwZI78zIffad7FzKsYRe6Pon4
         rCdTbJ2fa9UVneIETT/T7HU9xThkypPCvoULkoEwdXz+WocFnQbj3VRecVXrILMepB2s
         hOYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927391; x=1797532191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=XVOm3n55qGlj+JQFMfxCayBiCSqVCZhk1o70Du6XJuEY0gleFcTTSPDGWeiHcE2VTD
         lTVj/AFd/cCAbChECS0Dmqtr55fyrSpQeVKFpc1RSgGSvQh6LhtXSfBILnUNAIodLnmn
         bbIZiXzOyP4qs5auuWubHM2W6K98EOLXe86vjpf8UVQTXjEUfGh6dIfoDksc364QgO+B
         JHQ5GqDVx4QvZ9LmxaCbwmGXftxyo5Ukk2vjTb0EnhJde76QrvN4R9Su7e+taC3iwgJn
         ERNyUGmVrGc9wk0JpmVM7pcq51AouaqGFU8pd7yXo2ZXccqLC2HcpOrT73C4T/uH53tC
         DeeQ==
X-Gm-Message-State: AB4q+uFL73eAngeaLOK8YC2b4L9ZSPa6GrdDkvSVyMYyvdXwSaOOhHP9
	icWT+0Y5BzYYusz2qsDmMzfK1iTvVmc3D8+xy4jt53mjwwbq0x/i+rQFgppSlDEa
X-Gm-Gg: AZFdTZd/2uCuKlAuK8Uj50GI3SuFdZpZqYTBRBtdj8uduNzuSvrW0+rrKJK1komuTYw
	w2AToP3Pyc6P+goDSfn1ix9JDGQC4X/FiWjDsv7w9NWvVZcLu+/CbPCH5niUebaNVUPvnNJls/9
	izPZVnztAhSTzRc/b0hNGVLCRvxxBmdHRNC1of6ml8PJEnn0jye/eEJeVmZqRlFgxp+1oc1kUbI
	3dqP2vi+Ambx7aXCjoLpdDX7i21N1hJjm59VPYXxf9+2gnakQ368tWy1QSqwxkRD+hCZPO8YBlA
	iI5zD7De4j6q8m5q215I4faimFLMTRVou9YmaH6TgscVWG2+FW03YHivvSQDveBTZ28QikCpnea
	BlMczgkULYjOHDhhFIfbWebOmjsSr9QZGE97xIpROXqRtEGCZ0shMX61wjVRreciedbB5JhFn5P
	qLPT7ToZEsSoseh1eHAykMCKuJkth38vT7qwqPU+EO5JNA54Hn5NbjFbHSNOK5gPJqfFsAY8e5J
	u7XcOZ04uVRyLfCsVChBquCra5URFxecTKRmLPSNb5GY0McX6KLMCJIrv8af3+Rko+vHuSkRidR
	brthGF8p/r4tGOzTaJvoeFKBKqUp4ReTL43s2VvVfP6a7tS/RjZOk5Rb2lO0T/NBtYqWgv2w52E
	UF4xyGfH11jusn+YVvoV8efM5d2wTLxka28KhZLNkutb4ZFm75l/qCV8=
X-Received: by 2002:a05:6102:5486:b0:7cc:94e0:ad23 with SMTP id ada2fe7eead31-7db4900f4admr4961795137.31.1796927391331;
        Thu, 10 Dec 2026 10:29:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm2488425137.7.2026.12.10.10.29.50
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:29:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Thu, 10 Dec 2026 13:29:39 -0500
Message-ID: <20261210182940.3737252-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210182940.3737252-1-luiz.dentz@gmail.com>
References: <20261210182940.3737252-1-luiz.dentz@gmail.com>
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

When a BIS of a synchronized BIG is accepted, iso_conn_ready() copies the
QoS of the listening socket over the one of the hci_conn, discarding the
receive parameters set from the LE BIG Sync Established event. The socket
then reports the SDU the listener was configured with, or 0, rather than
the Max_PDU of the BIS, e.g. 0 instead of 120 for a 48_4_2 broadcast, so
userspace sizes its reads wrongly.

Keep the receive QoS of the BIS once synchronized to the BIG.

Fixes: 0a766a0affb5 ("Bluetooth: ISO: Fix getpeername not returning sockaddr_iso_bc fields")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/iso.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1ce321c9afa7 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2605,7 +2605,16 @@ static void iso_conn_ready(struct iso_conn *conn)
 		}
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
+			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
+
+			/* Keep the parameters of the BIS reported by the
+			 * controller once synchronized to the BIG.
+			 */
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+				iso_pi(sk)->qos.bcast.in = in;
+
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
 			iso_pi(sk)->bc_num_bis = iso_pi(parent)->bc_num_bis;
-- 
2.56.1

