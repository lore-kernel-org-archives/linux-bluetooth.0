Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902631;
	b=3FTpIXNVvcIDw8ASVr+Ipq2g5dMDBNHEVPxv7zBRKuQoo5vgXa5U46iMxRWMHiTl+XPK
	 2FgcFvSHMn7XdJqkTi8owXZ38zp/OiprtB8mnT0YaelRP59Bty4zOxPXmMVCi5JfRpDPH
	 t8nF2+KXBvGJg3ROKjFTCABGUIjx1oVqLR+NGWLTBCIMtNl13LarbkX+VairYnyhrPlX1
	 xUn9usMzK4iVLJrVstYGIiaJkVyC5+DGmO7znrRSyp9qsNYFhidtLcejXPTteXX+VTA7w
	 omFo7gcKD1qH3XROjLyFQOwStQsjYZ3TfmlZMfo5J3jSLyeEjcu8RsNQPMESQLkaX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CCcdR4X8LVNFYJN7KzVuZ8mmdX3JFeOCIk9RuVPscHw=;
	b=BAoyGP5KYKuQqWmeBoi8oh0KvjLgxJywMWEmIyxpbp1Cs+SEL2SYbfiK6Rjdrz6u4Q4z
	 XSvwKIEPvfRD656mItMnOSGmPUtCZ6j9LuivAI0sJxwGgoCjGlp0jqkMcDDhgl4QF+Zut
	 QM49X25hLwjK0ZkEu3rwml1Kn6y+pHppkquiUKBiOFGijUQUhHWBB7+Bsw/3s2UDgl2rR
	 FwRL9oxQkMO36mCjluhuQWnOcP1HOhk7wn3sF07Sz2I07nTafWiOoBvLXcGVEetdo8PW+
	 ZxJZYO3bAGrCHZjnVDWOPh05xFl+uqmLZ/M7EZwhzda2RV30biUxjx5wo3wNplgjmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=Plg522Sx;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51490606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51490606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=Plg522Sx
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17448095e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796902630; x=1797507430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CCcdR4X8LVNFYJN7KzVuZ8mmdX3JFeOCIk9RuVPscHw=;
        b=Plg522SxAlVYN8LmJeGTMSZjU5AOGREJyfRrxHoOIj4Jxr4VEgyboCtfS/cUKJ30SZ
         cNTXKsLb9T0cdqqDPvJaeyCo/tVCb9w+xEiRNBAMYkJL4nbXQG2oaZU2KdM545us2xCB
         Jf1xG+fnidc0nPiQZ5pjGcqxs9gb41zZV3oPE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902630; x=1797507430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CCcdR4X8LVNFYJN7KzVuZ8mmdX3JFeOCIk9RuVPscHw=;
        b=yDIjWW8hDp7v4DiL599ZI8wxYsHjO6kvuRYqdYRdnXbFh2zOB3/uYZt3UUhGGi0VXp
         /gmhuGS5uUDFECh3//E8HX4IsP9KDY17Tbv+Nw0cq2IuenaOIrHQl2VQWh7HI7fuJQT7
         YSD9Z0vgGi2OZMQT5oq2jc5ezGjD+yKx53TIgjDmmZKyOIhTW7BT7dQ2Hm5XgdGrKUgE
         yNCqJYmbBKNrbjHM9qo0FERjVfRVrZycwCx4bOEY0udem8hsSFRaxnxYaeQ1Ewg2VLtO
         A+8y9pL4AS0byPaiFlp6Da3y/Rl+bferAzujmgkUQCrafwJ9S9K6FWThhR2bXFAsm9AO
         s1VQ==
X-Gm-Message-State: APuU4Z+wmcHkHXDprKRU7SaLTGIM7og6H1LiemIj8FVMESKBoKiceYsh
	pUdk7zd4vhL57qX3knQkeSzTOblx/Q5zjSHwTCjL0wYOFnhA48YQWNkfM2NCLOqxOQgxx+Pj70C
	aNQI8UDo=
X-Gm-Gg: AZFdTZeYNT+bddt2pYmz1zVIL3vg41Mu8198N1ZrN4tcuozsoks3JSXPpXLiijadu/a
	B7PLawf14mFbIslyxVy2rCCTPKowFtW6COxN0/naq08ghiFq9eJxO8Im2cV4w2lRr3Hn6fOYRQt
	71RBX46LnRjbaM0pJzyf3kzNe9yLJ+qgsgjD3Ow2iojnl7o7ero+uPTkukLyxU1h/mj8jpgL6nG
	qHIxdBLyzFEtTsDRC7FbVBaUZCZOtvnb0NB7qoO6oZ+DYz6gqO08km7jATogx6jnbn5W/57ZgFh
	Q78IwFxRTEiY//+Mwdtf7hqM2T8MwVyzKYF0pYe1l4eWDYlBh8MBTfco7L24qhuaaSaqdqaURgW
	yXp85OcEMy5cvclrLTtumCT9Lu2+timn5NuRTodrniy2bE1rXS4Dy8k9LmGnJXglJJy2VCzL+Gt
	M/OvyxJqjKsQ2/ouvg0NwiCNHO1YTV4aHsP8JUV7mqame9trFRM6poc/fRS656iME6bz/Gw1A32
	g5zuC0HzAJM6Q3V8LHsvUV+FrqfyucSgujJzBbrpGOSes2mW3eHnh4MTS7TBVyvAGq5bZu3lxuM
	Gsv8KfmzItK5PGOT/KWFwgTL22cbRCrJvT2SLgnw3kIj6o8PBwW61GSPCqPc3hKGjLfdJEM=
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr106231995e9.13.1796902629683;
        Thu, 10 Dec 2026 03:37:09 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm57996615e9.4.2026.12.10.03.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:37:09 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ RESEND v3 2/2] unit/test-gatt: Add test for indication without a handler
Date: Thu, 10 Dec 2026 12:37:02 +0100
Message-ID: <20261210113702.690719-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
References: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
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

A server with no GATT client on the bearer has nothing registered for
Handle Value Indication. Check that it answers one with a Handle Value
Confirmation instead of an Error Response.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-gatt.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index 70edf6c14..abb0de9cc 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -5301,6 +5301,12 @@ int main(int argc, char *argv[])
 			raw_pdu(0xff, 0x00),
 			raw_pdu());
 
+	define_test_server("/robustness/indication-no-handler",
+			test_server, service_db_1, NULL,
+			raw_pdu(0x03, 0x00, 0x02),
+			raw_pdu(0x1d, 0x08, 0x00, 0x01, 0x00, 0xff, 0xff),
+			raw_pdu(0x1e));
+
 	define_test_client("/robustness/client-mtu-rsp-short", test_client,
 			NULL, &test_client_init_fail,
 			raw_pdu(0x02, 0x00, 0x02),
-- 
2.43.0

