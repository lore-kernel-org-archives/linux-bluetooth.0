Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617302;
	b=pIwi32LSmZM2Onjb+CNbjifFGclOysgBHnWiva/VHZ+Wk6gQvQmNv2bxDzBlDx19LetS
	 2pXXeXaNT/UFJVJ7PlwC+Wy7yh4laNKZu/QTzvbUqI9P7GXkYgtWIf5XKp6l03L0sw67U
	 6CZFfjoI4qCndCJApeNZdVSUQbw/zoZyriw6mVnHqDsWefc+oxyerCNW5xb58fthdCFZf
	 yu4C2VR9t5ksv4BcpP0y/VWTn3B4LE142TYSlIIX7PAezJL6QY6Uw4Vp9MhWWjxz/jBFt
	 STdDrnoqXvgZljY07jwq8zy6bmstzpp6+nuXoNU63gamslNVDKENyu7mqOefu0Idrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lyD/iPLjH1uvxeczg+9RIG27AT8xVMKMfeGxQtyYxKg=;
	b=EftPxNalcnIPrsmlYbZjLfXtgF42N7GVIGNdW7o6UjVhnwWVIirvrrxXK50KQDdFDt14
	 Gnb9acBdsQQzb2Noh3xCsLbU44KXE5mz/9Om1ZHYA14zs/iOJ6TUxPi+w3QgetJ6O6oTX
	 l18X+ptasXdn6bAedNVP9HApir86YFOGfStYjDW4eblba2JpSxdFLP31YO7TfKAmHeWhk
	 RvXXF+WIU+rzQyWHuLClYlKeIvxRwIfwiHGRS1UrQyLrAw7iBrYpcgu1E3IC9SigtBuR4
	 T7mamdWSOE2BEmR729NmevG+zJzMLpBOzX/Cz3sK8iSj6wnsjdPM8Ye1BH7RiSNlupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GexU47Yg;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8005606A32F
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8005606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GexU47Yg
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2030552c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617301; x=1798222101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyD/iPLjH1uvxeczg+9RIG27AT8xVMKMfeGxQtyYxKg=;
        b=GexU47Ygy8zybDCQO7hWK4acEFHzjA8j38pgJpZjOapkctoxZJAHZHc5mwuoxrTGse
         Dhsnc21pa7N/ZymDdjho43fwFfK4ySxOK8HSt7yA6PekPAh53nPuf5x1ZsXbpzr2YUyy
         +EXTgd2bHpNRewaHm45MJubUhtLG9k/ChkI+JkgmrPsz/gF/lHeOk/cKEibJucaxaQyf
         pukEdxEcajCk/JQWSVME6nlVUxDHjkpG/LOHNkKHjy2ynaeNPLcampoQHbuPSlvVLwyl
         LvQyYMSBXhJ6pmU8y0l97IYPY2HO+KIaeOlhWLHAQn8UiRVFXaNjnz4uC/cb4HRr9GfJ
         jRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617301; x=1798222101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lyD/iPLjH1uvxeczg+9RIG27AT8xVMKMfeGxQtyYxKg=;
        b=qtHK/8LDGeCxXfLTYc1UdxOHX7Z/91UPqRj80XVqw8Jse/nqlK0IWP9kH5DkIT2nMe
         o4vXR8mH4m+v13s6DD7xGX5UUuOoW3NHy2WbJ5aitx1ES6b8O7qA1fInFdb1EGrGTMOK
         tJVHk23Z8JcdYs5Wyj8izfDSmBH17bnVHZzd8LiOA1lcJEyld0U0OI/szXUkDQgv0rY6
         0Wmg97312lTgjvnvA/QNh8rgxydPzhL4rIJ0sJNxLNqvagfA7j3tm2Nkdpwa/b5nG/Te
         cRtfEKV6H5G53mwt3sp0nSRdwRn3DQuqB9XJ2usL+3tHBt0YhpU9kqr7cTioC3PL7Kh7
         dcSA==
X-Forwarded-Encrypted: i=1; AL+hErFeAMmT/rxcmBlYGMQZJYMQ3Jo3KSEdjqhbezoUPyzXczLv+geFdRcK8qBls4BHfgl8cpkcPwfETClNPykdM7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtxt7dbdONN++mKp5THvMDf/VbY+igBHb+vRz9dGoG1GmeGcFq
	5Nvsz1RNuU+3kwbX9nZAZ69/ilNWGKJdu+I3dqJSxiuLkdpbaF0OuqpY
X-Gm-Gg: AZFdTZdj71axPRh1VcbfAc2Yk0U9X9iyWrU2D9BcwXPZZ1MDOYBVf04xgynIenksAA5
	/X3U8tt1P16P+JjDygya3YT++VRkwDtJycEkLQF3hd6DWrlrh3Ab7bw4JGD5MHJ1JiqKrffdbq4
	h3Q0Fy25gieOU+ovzRItH9ErVgm1FvOt+/xpKesgSSDWVTKfYY+7X4EI62KevyX5H5yXIeeKZCA
	EpzXBXdRJTQf1Vggu06L82aTHkJgOKEFKqvHi99nEPm1uh7Y4bzhoK1HMxdOM/F64VZSo1BCiZl
	N4SacFruQnrpw1YeKXPAYhX+Vfa2nhh0y5456iXo6cZTkTvzRHRyxIpNES/uDwS5bERJ/7TiRi6
	4g9SMPW3pWaK7vtTfNeQVrfDpR1cTa2gFENGK95d3VI3Z0HhBI907K6dQumYkbtELZKZnLIKhux
	4q34Dbba+oWR+ujplBwbpw95s37iHntcZ8AgjPCGCSGt6NoE/zbrV4gAh3t2LCtmw1KFnYf3DUw
	MigtaQg1s72gP9cM0fVqeNw4YYO4+TNYTLe7u+hjYYgDNBgVD0g1wpxXpZBRrZ0f93YSw2dwCHT
	Wy5CR1ZXs9QdTfv2KDJDHyVmym2fWY+Ae/+35ZONhJpa5+9Qd4v8dA/S0Zctv8GfVGdHdJC2GAR
	RxwhcyAQr8j4t06dWwNRTaJ84TVAp
X-Received: by 2002:a05:7023:c9d2:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1bc0bc41ec5mr5690512c88.30.1797617300848;
        Fri, 18 Dec 2026 10:08:20 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:20 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next 3/7] Bluetooth: btusb: use typed accesses for Qualcomm vendor headers
Date: Fri, 18 Dec 2026 10:06:05 -0800
Message-ID: <20261218180609.52-4-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180609.52-1-deepspace185@gmail.com>
References: <20261218180609.52-1-deepspace185@gmail.com>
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

Inspect the common vendor event header without moving the cursor.
Consume it only when the handler takes the event, so unrelated events
remain available to the caller.

Read the packet type as a single byte before changing the skb control
block. On failure free a received packet or return the send error to
the owner of the outgoing skb, before taking the transmit lock.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/bluetooth/btusb_qcom.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btusb_qcom.c b/drivers/bluetooth/btusb_qcom.c
index cc4cfcde2..104aeb514 100644
--- a/drivers/bluetooth/btusb_qcom.c
+++ b/drivers/bluetooth/btusb_qcom.c
@@ -2537,15 +2537,15 @@ static bool btqcom_handle_ev_vendor(struct hci_dev *hdev, struct sk_buff *skb)
 	const struct qhci_vse_comm *vse_comm;
 	u16 vse_id;
 
-	if (skb->len < QHCI_VSE_COMM_SIZE)
+	vse_comm = skb_peek_data_as(skb, struct qhci_vse_comm);
+	if (!vse_comm)
 		return false;
 
-	vse_comm = (const void *)skb->data;
 	vse_id = vse_comm->ev_class << 8 | vse_comm->ev_type;
 
 	switch (vse_id) {
 	case (QBT_EV_CLASS_DATALOG << 8) | QBT_EV_TYPE_MEMDUMP:
-		skb_pull_data(skb, QHCI_VSE_COMM_SIZE);
+		skb_pull(skb, sizeof(*vse_comm));
 		btqcom_handle_memdump(hdev, skb_get(skb));
 		return true;
 	default:
@@ -2623,8 +2623,14 @@ static void qperi_handle_acl(struct hci_dev *hdev, struct sk_buff *skb)
 /* Implements hdev->recv_vendor_pkt(). */
 static void btqcom_recv_vendor_pkt(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	const u8 *type = skb_pull_data_as(skb, u8);
+
+	if (!type) {
+		kfree_skb(skb);
+		return;
+	}
 
+	hci_skb_pkt_type(skb) = *type;
 	switch (hci_skb_pkt_type(skb)) {
 	case QPERI_EVENT_PKT:
 		qperi_handle_evt(hdev, skb);
@@ -4256,11 +4262,16 @@ int btusb_qcom_send_frame(struct hci_dev *hdev, struct sk_buff *skb)
 
 	pkt_type = hci_skb_pkt_type(skb);
 	is_vendor = pkt_type == HCI_VENDOR_PKT;
-	/* an empty vendor packet has no path to reach here */
-	if (is_vendor)
-		hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	if (is_vendor) {
+		const u8 *type = skb_pull_data_as(skb, u8);
+
+		if (!type)
+			return -EINVAL;
+
+		pkt_type = *type;
+		hci_skb_pkt_type(skb) = pkt_type;
+	}
 
-	pkt_type = hci_skb_pkt_type(skb);
 	need_lock = pkt_type == HCI_COMMAND_PKT ||
 		    pkt_type == QPERI_COMMAND_PKT;
 
-- 
2.43.0

