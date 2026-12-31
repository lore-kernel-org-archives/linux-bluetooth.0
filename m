Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710213;
	b=Noy/5cLjTaRCrdZRgx8s6XmMKTH3SV6d0UBWm2w/x5KAJOW9RlHlYsd7VYffbXcNbceL
	 qb3BVVoJ7wz9FaO+3+urPavOAWhMwLe0HUtv+rZ5LczrB4C77pjsJdDROYGGsXFZQeckb
	 3TPw1wqBZR87Wg9zMxWx+beG+lTmOqp+vwzxMntWXm2oRzGLeFAG9rlOphIezq4/JdnfI
	 KqxhI5NECZUt3tJ6vsUoyBQYeSuGHz1FyCKkBtQSKHN/jqQu5OcrTKerITt10Oa3IpXZL
	 qWguKL5JoSbNIm+wsVlMIjaYP83oxJ1tuUQQt+oUX+DU240w1sxROJrXjOSRhxsy++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PFJw930ec1V8BHWjukt69iJ0MoIya87kQrnW7c4pntQ=;
	b=MyMgWYM1Ow/ONKbQRWb4lwRZ4nXWJM1lxLf23e45Kg+2N74ojosDwHfOUOdAMLfxoQCU
	 1PsOWcX/+l9cxk8EjtcxZtxSz18m0iwyymISTN7+ZZ8HPp2nLTVgORtYBafB5CwrpXLDZ
	 18rYqObcYOBHgj+s//oimW80+3WmXVCLCtuPONxs5p3jgQcqITZFuk6ZAnMwcagChZm7H
	 x6xzV83v1X88DTQCBGKKdORHPZkov7xYS/n+Afgu1HJBMC3DSyMUGmPizmvdTDg8yenpj
	 SZeeqIUP1w7Kn7eVYulhQ8S0YBSWyyX3XZwHNBfwX3i8ySSCWsijcY8X+tRuAF0qgGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKTnJ9jp;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D708D606A683
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 09:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D708D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKTnJ9jp
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7000101f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 01:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798710211; x=1799315011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PFJw930ec1V8BHWjukt69iJ0MoIya87kQrnW7c4pntQ=;
        b=yKTnJ9jplBrao15obibsmjLNDoTh7r2c2f6Z8vb6S4Y9OZdee1vZGl2Z2XXP9IETgK
         N376ZzxKj8/QCUqXLfd5eBJs+ffSSJnG2LAKQHMajWJE/L6m0sCIzn1PEXy8micFshY1
         bntJaLSsO5g3/ugyciA+4Xi9UBMNSL0yr+SdeB+8iH634b1ctU2kuW59apb5dDI+lqU/
         j/wxZe48EBQYBAAItVXapBusHEgJrZ74VZz0Ppyjx/0ASEVoqQSaqYhbLRxx3e3cCwIW
         VY2oq+mhuTgZ6ur8r3fcUDlSffZgS9NpB1Gw89fWxYQI0CZOmxym135FU3dh/PTOA2Ji
         mH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710211; x=1799315011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFJw930ec1V8BHWjukt69iJ0MoIya87kQrnW7c4pntQ=;
        b=JasydXU1t3Spobr2dRNul3UWtPVKA3hP0oT2Oq1P4Glam2ZSaHO7AweBHEDgM2WJPV
         edAflXKLJI7JjO6NaAMhhRx2uBPqNjWgQP0Aanab2syyOIvDR1yiE1wWobvc2Yi08Gof
         s2hJJeboFDoRXvLG4D5LoyY+g2QD2al+Yuo2xFL8Yb+JAoRsB47vzkEMn6MrlG6zwH1y
         jTwGRxwzwwFcTquFxtQMNUZ02Y/o6ZEctjQELFTmyd6JPNXe2N4nPZKFsWzmJHcCp61u
         nTL6re2uqfjDdmNtGkT42OjrWId0K9NFRsluOlF50zrzg048kqX1njVFmS3KQacnPGxe
         seyA==
X-Gm-Message-State: AB4q+uGoopDNEEySXtAJHxLN54HHQoZhXcyA8ma3ENnlowylub3VXKF+
	nHdQinNtaMfPs/imLoxAQaYH+9ifWZJwT7huGGA3IvstRyBDTLrPXt7BGA0KRt40
X-Gm-Gg: AZFdTZf9NSxipMtp4JozOwFzFRkeKHScOiJ41rrfxfPcg/lseSoe7goJl5Ik1efN6Hj
	/4sIZGoSggoxxfnMV0Wa0knLL3vmXIGoRn7eiAp/7dObbd7wujGqcYWiSxMzi+vq2gjke5QyZFO
	+OGRUPTdH8pJYFamaEq7ZqoVSJXxd6aixYtqlKm7x4J5d+LD4E1ALsrVPZdCAlCpcK6PkamyX/Y
	Xne/rtJZnziyZV7LO26igT4Ot4xcSfOvUz4Nus8UHWHFEKu3uTt/gV53cvakzm+haLPtic0MVcL
	dNoZfiwhVjK/WV2NS9WQ6gmWBV8OP7TN8xe8fpWxWKUrLsG5CNma1u4lN4ARSedf9fr7bfwdGT1
	M3eTxk8g6o8cy9llQAPdhVZ5J00scVi9oxNY2SYsLxz3hnLVIUSx4i7mBBKb/mgG7rQmoEDdmd+
	iNi/O6G2frFBivnyPFKnkGGkR1SX/2YXMkeMYWeNYt7CjvUG9K2OpyNdnm1Fyt0bJliUoi0Kj5A
	AbkcYed2F4G8eWvQgLuKgwHkyTDQ27iUnzNYu35l/9pYpC9/lLRxYvEpH+OhGVeCS97NAgeEDog
	koe1vWgub5hM0nOdpAUILK0ANfGLbqUnrVdCE7wmCxEUTmrnGKjMIviEHOqwhBAWwUW/EWYLl+e
	5hu+aGCGjTIlYMcEAzILeCQ==
X-Received: by 2002:a05:6000:613:b0:4f1:5205:1b86 with SMTP id ffacd0b85a97d-4f152051cbbmr34384504f8f.27.1798710211068;
        Thu, 31 Dec 2026 01:43:31 -0800 (PST)
Received: from ideapad-amd-linux ([80.117.238.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm59492168f8f.13.2026.12.31.01.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:43:30 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
Date: Thu, 31 Dec 2026 10:43:22 +0100
Message-ID: <20261231094322.145804-1-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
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
index 3b172e8f1..8c0aae51b 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -480,6 +480,21 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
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
