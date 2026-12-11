Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015866;
	b=XS9XaZQfIaBMENiFAdulQmlMfiYIy16GzskmRqiWz1KUMmybssnGeAvI6tX9KqMa6EXN
	 V8K/N5OO8EgFoBRADKIGM7zvwybVVDQ56Z93ZXx9i0wwzAjzzBqRDXw2AT6oLDTgljA4T
	 VXCEq2rksp07NhTUaLdu6/QGQVEHNioQ5lYAVT1d1XaUPf6aRHSzbf4DourvpyK9PprzI
	 QjTn7POaJrALls6qBG2DLmllsH33ksAIMAQZrJ7cC8mfdUm01Q/hMb1buMr4qCgte3FY4
	 0wS+8P61CgCozCPKcgUbUmaYaW8fkQBuuplfKzhxHzILgRuzZ+Al79DOAhfNeNW4+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=yFz2+1Tw0UZZ6F0MJRw2NIvLioHYpthYoFnS3alCZv2NMOobr049L2vMOJ9nI8iUog2F
	 aXxKQISVVRSs83Y6t0LBxcbaGvBAS3lh8BvEHqr2/E99r0x/DS4Su8xi1Ci08e20iTnB5
	 0Vv31ricPN9RYWTHzwFhhvMVZ42P8joV34uFGawHPG3etEek2JSuw7F1ddDJ0DFCZSRjF
	 P/lTRGEbRSzYVM7sSTARaGs0+S08Lz93sq26N8goZDWQfOBj/nxqB0iNLCJX/+41BdM9r
	 a4ASVlaz6QEPoAWO6hPGI+0r9/3KcG7F22FsxATo+D3ZtPKEVFLP0ifJ/YRgMtn66HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myTmdhUy;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5B5606A330
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 19:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5B5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myTmdhUy
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso571592241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015865; x=1797620665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=myTmdhUyq3DrXvn0ixl/3db2hE0siT6QG6KUcI9ZVVO0xNlKZyJufBscnb2yf5Pk+F
         f3wrr/9EZid2oZbpsgCaa0A5Lyrjaeeeh7KpQOEFAK0gW/x01vRADLtsPfhX+Ja9p/0u
         faODGht+CRwt/hzf57p670jL9OVMQMmRgSGn8fiYiLhO2G7ZL9Nymn/EfCCTOiFZDW2G
         X25MfMVQVYaLL79c+DUDeYcS+N8tostYynKbWyOP5s1G/g01Pz3drqEh+M/cvKk4UQKI
         HqV13Y0Vm1us8ATH66KBA6FOoB3BUMMkIcDSTNpCHZ/Jqx/iOIZoLVmJL5K1T2y1zFPe
         aK9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015865; x=1797620665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=xtb3zGM81xlFOZi/pA+YqvYCvo65FqCHi1Y44vJ7aVdq2MDx+gVc5EJZ7lRIKcXMxE
         FA/NDQZ/T7eU1456Kj9djIntr15F2TkOd1WKwa1S8l5YV1JHdv/xuBnvIYZquVaAwDhV
         r3eNrPNtdTY3Bbd0iW0yLu/popravdn/66e8hXWsfOt6Hkg3G7j/Ip2IkQQzPH0+wKdc
         IJVSsVFLcCbNSO5UemF3AQQQyLSZWz4JES8qZIIMZ9Kr1+Bhdq3EBdjZ+2xuEASVeHyU
         /uk8FBKkEf2Y4E1LlHZTF+/it9OEw7wUJwFUpbjZ+kGrBl5Ej+M/8Lg9UUlA6NgNamRV
         Co6A==
X-Gm-Message-State: AB4q+uGp4oPjk4qwP27QfevyE+6PAxVrODguEvyQjmDS/3s5iRX1+XLL
	OE7kseIXF/dtZUw+KSfz45Cqf+VnPSFMppMMbv5MqgyrMflFyHQXkz0nVn0Kgpy7
X-Gm-Gg: AZFdTZe2jTFC6ES0bpcRsVEhg/2zQ2AldnWZgtKSfV9TvHl2yoCYGnaZ2CLSQcsTDjM
	dCgdgCmlXQqEXrDAgG0B1X4cVkLDJNlcKYaLtYSrES8w7hqQHhcZkE1+j4qGsWjgbMK0peOm5lP
	vb990mpEDjdn9vuLibCTq1DQ11lXuV2JicZ1LeB7tYfPS94hSbr0byIK+ccCb4Q8DNgf77zCJOI
	eJGgMWXVREDRDLBETEYhNN7XJGJP10oE+lH6zfVmw1Tq3wUbQ/jcUSSXhywx/XhuHFM11hTY0rU
	kAVOaF+NIQl7ROXq0WATS3szBkjYD7uxH1LT8pQ524qXbafPH75uaDDfAxcgeOYrF1OJPq2nQhi
	Q1ephVuXPwllp4+JXHzJUpbIEzabPzWbQtd6kvCCAm3caZHVI67uoNbjuvc6+oDLTjb1U+z0ZN+
	+xJCKEH/WX/brqxl05ttMOls31k8vu8NRIHVafbFhxNj3sPO3XUVRi59awltK6JTXIpUhNjT4q/
	AxE0A8eSoElAUSThcyfVrQl3ftBOc+jd2NJOYJRooGn0lH6Wm9HFQQKgmLk7LFdtkc/nyvgPVvN
	BVemDYBaPFIQPuhORq8+YKzRt953cYug/bOqGDIXOGFoqjmfzKUi4W2aw7JmtRord08cGxyu4yN
	JUi6EWCdb5mn0K+rpgGr+GLvxQ7JgRH57eM+HZcSZNfpM5+ODAH1rRP7QMaQDfljr90FeMmUf3f
	CY
X-Received: by 2002:a05:6102:b12:b0:7db:1828:d616 with SMTP id ada2fe7eead31-7db7313e924mr3282247137.11.1797015865071;
        Fri, 11 Dec 2026 11:04:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b798sm1405535137.3.2026.12.11.11.04.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:04:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v9 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Fri, 11 Dec 2026 14:04:12 -0500
Message-ID: <20261211190413.7250-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211190413.7250-1-luiz.dentz@gmail.com>
References: <20261211190413.7250-1-luiz.dentz@gmail.com>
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

