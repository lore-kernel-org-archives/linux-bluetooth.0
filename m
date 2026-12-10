Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937126;
	b=h+Jzi6tXVVSbxPbIk83adK13hlEHXWWYgC+YBvgZkdJMQou7sqpayUXqyMLVjqEFh4ni
	 Wtyz4FGWWyPdkhScBlhpUHkbtR0vMsVVYOuSjQcI+vCWh84ZqMrVEdjK1csu18+7Ae8vc
	 mG+qbACRRfP+Bgn0VakSzTKI4nXFK6WDoydS/yTGGxNYHSzDU/WpsbpIxIagR8PKAgNjd
	 eif6kZjZ0DJ+wOGQZ6RgXZRcV0b9kh4xwj+Vw/Sd2FruFqrYgCs+smQDzpUZQw16zIPFE
	 S2nQBb/0YMvVQVI0PfJxCcflSpTdmTzA8USlZO0sx7QdRWLIFdKs972+HSrI9k2QnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
	b=LUg2iXp5rxEPxXECaf8zci4l4mOznsDc9KHMsLWNSDDGWzIkDi+JxrC0o/fiPwsQN5hL
	 UO4cwmKlE3nlg7xe69RYfzEfr77KILJJdYRClS2Wzi++Yz4QGJTZQLOirY2hEY5hEMXfq
	 8baqwuj4KzXQhdnYyOGFPJQO17rYZus5LbO8QsLNVzsoAW6y6ZzutW1tQbqVVxk9+sNfM
	 HRQ5/OYc+Nd6FpO6nVg0mhOmaskwct3IrZheF2MVHCxWDRWFsJ8afqVuceOIK8l9ObiFJ
	 HhG9stQ97MbB2KmKX2hInlKOKmabu6q6wVfr/vWnYjcs2DgkZRdYVCk26QNNERq9D+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRVK0jwk;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA884606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA884606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRVK0jwk
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9905d61449cso47814241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937125; x=1797541925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=aRVK0jwkfP+UNtOSZICHhg9yvPkhGmRNu8Y8DRnXwhBQlEdjUN7GSMqEBF/f1BLHDE
         ZFRWUwpFXQOuhh46s4VOE5gt4H3glXm3LX3Y+3BDxcm/neq6g3SasU+VDTFpm3ptSXTx
         TJA24GVnmtVqXjbGJDrC2/mKCzmmx8JK/N1CbcJUnPYMW5K+rlF6qWQihCTIRwLoWE+w
         YmFrYUuzpOWIaMIvkBhiR3y5TdYEL4gVTn2rHYe1cxaydHKFccUdt5TWo01kUMtAbmMC
         KFDLLnUTJtmpLpOTO44/2kYtLnXA+fuNKy+pdPoyt1SfEHpF1mkTecvdMPoGplnnJV8s
         Oumg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937125; x=1797541925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=sdsM180BKQXxc6mBKVrrznfmM4zYOTS6fMDlsL4bp1iEpLz8UML5YkB2UxyYW/e1gG
         geh3xBjG9kSLymvXkGWq0Uv/mCLOKaxmjnD0ca/HHYzTDJPg+JATBuwYqm/DNnaLUZ7P
         roI4LdnWjOf/xqKj0tSGlFn2zS0E0w1JiR9QzA3pKCrArzUeeH/aGZ2SwbSXEjQvLfDr
         ga48oodWvqsaS/1kUYwuc8YbLxV1iuuU4Wog4+t5VBNbvT5MKZ9k1JsVuKEr5zK4CFQg
         H9kGHvYBdqixl5pACv5VRBId+hAzzI0yJRO9/y4Ju7YMfx1ElZaT/KFER3+n+5VC411z
         pRNQ==
X-Gm-Message-State: AB4q+uG+qbcVmgApnzgkob5yUeDSCmdKwvV8/enhPjfUkmPfpMqJN53d
	RwX9SjZ5nbd57oZOMVNLdqxgW6IKoVmZ4nJXO+OQ54bhb3jZC2ygEFeKVZimGZlq
X-Gm-Gg: AZFdTZcMVAgfn7gU6eGelrODJqD/to9cB6bub38qX3ZikciA4Y/dVDqw2KYsZuMuUTN
	5Kqa9Y/JC8M33XGKn+DhjPfWNu1y/c/qQGK8h4iEyQpry6adDrJVFMIzbNnXmWhgpUHO5DR7Or1
	fJXlb1/N1Tj9aFI5MEcvakJ6RrMzKPZaIAXw6fjLcl+H93sojEezmHSFQcNuSreIIJUupDhHIfc
	cYnI7G5MnKerb1O3UOXL9x2kZkVO6+ugwgwgyEwtRNurzYW6ZIXhRQe8Iavl9xMsj01wko4ZF9E
	0x1E50BoFXUV9WEKlDTGSfNjcsXDQwlLLoPA5N/fLfLCtY1s4NLNN2W82eCv6cNSDQg+nR6KDXA
	Cen8H1FSHuRS8ALJva+n+cvvDDXT1WmBAApEroZ5+RFiOW1bAUP7UzoWxl6X5cOaVwHP5nL3Adw
	qFuXaDu9yktM6jKGPwQjWCRyAcB+1dwT/8HzjrpMH88wphhCpCeVFxR8eVPJdqyIeNm0Ya3m7yN
	nG4Ov2Mj0W4WMBdyocUGrJT9CBY++LdT8ZAG9R54fjVxTZmiLCfcieBdjq3bGw5K1zYTa3QOCEO
	SGne0nN+O1vi+kJZAG4HzmkDLnZ/EKGYTIGBHHfYB+TSitDSTYkRC60IhUtIPWVuBqntSWz/D2F
	Yn93YxJkPKxvaJuT86cTF/ggVIqGNDSGuntFedRVq5KzLAIXGyZmd7xY=
X-Received: by 2002:a05:6123:109:b0:5f0:3bad:1a10 with SMTP id 71dfb90a1353d-5f06764c2edmr640064e0c.18.1796937124915;
        Thu, 10 Dec 2026 13:12:04 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 08/39] gobex: Fix crash when the transport cannot take more data
Date: Thu, 10 Dec 2026 16:11:16 -0500
Message-ID: <20261210211148.3821870-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

When the socket buffer is full, g_io_channel_write_chars returns
G_IO_STATUS_AGAIN without setting an error, which write_stream treated
as a failure. write_data then called the response callback of the
pending request with neither an error nor a response, crashing
transfer_response, e.g. when pushing a large file over OPP:

  g_obex_packet_get_operation (pkt=0x0) at gobex/gobex-packet.c:77
  transfer_response (rsp=0x0) at gobex/gobex-transfer.c:199
  write_data at gobex/gobex.c:501

Keep the remaining data queued until the channel is writable again
instead, set an error for a short write of a packet based transport,
and clear the pending request before freeing it on failure.

Fixes: 7e7d826aa1db ("gobex: Print error if data cannot be written")
Assisted-by: OpenCode:claude-opus-5.5
---
 gobex/gobex.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/gobex/gobex.c b/gobex/gobex.c
index 10a438391eae..f0ad5ea32c32 100644
--- a/gobex/gobex.c
+++ b/gobex/gobex.c
@@ -263,7 +263,7 @@ static gboolean write_stream(GObex *obex, GError **err)
 	buf = (char *) &obex->tx_buf[obex->tx_sent];
 	status = g_io_channel_write_chars(obex->io, buf, obex->tx_data,
 							&bytes_written, err);
-	if (status != G_IO_STATUS_NORMAL)
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
 		return FALSE;
 
 	g_obex_dump(G_OBEX_DEBUG_DATA, "<", buf, bytes_written);
@@ -283,11 +283,18 @@ static gboolean write_packet(GObex *obex, GError **err)
 	buf = (char *) &obex->tx_buf[obex->tx_sent];
 	status = g_io_channel_write_chars(obex->io, buf, obex->tx_data,
 							&bytes_written, err);
-	if (status != G_IO_STATUS_NORMAL)
+	if (status == G_IO_STATUS_AGAIN && !bytes_written)
+		return TRUE;
+
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
 		return FALSE;
 
-	if (bytes_written != obex->tx_data)
+	if (bytes_written != obex->tx_data) {
+		g_set_error(err, G_OBEX_ERROR, G_OBEX_ERROR_FAILED,
+					"Short write: %zu of %zu bytes",
+					bytes_written, obex->tx_data);
 		return FALSE;
+	}
 
 	g_obex_dump(G_OBEX_DEBUG_DATA, "<", buf, bytes_written);
 
@@ -497,6 +504,9 @@ encode:
 		g_obex_debug(G_OBEX_DEBUG_ERROR, "%s", err->message);
 
 		if (p) {
+			if (obex->pending_req == p)
+				obex->pending_req = NULL;
+
 			if (p->rsp_func)
 				p->rsp_func(obex, err, NULL, p->rsp_data);
 
-- 
2.56.1

