Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898756;
	b=2Lhfu1bPUhXwqKi4H2f3Q80I+dbvTnwjgssrUIiZlAkU5kzj/j9Ss+mvy/sI9otdjnDz
	 boRyPrTOw24ijtkaA01y+RanDT0Ja70M+dK7Mf9bHhroXJ5X23w/VhvOV3VesG9fgTzEB
	 qU94DYHO0Z+QlymA6f6cElWZ0NwYxVnfNA7756gY12UcSGnPhsIGZ2WBH5rvn8DJh1X8k
	 CUL7JGxLk1T0RteGWF2AMkLQFKQgyw9inG5Kb8l0HiVCV7AjOYFQiarKfP5Kmr/ZollHZ
	 gGiG5LI3E/I6dUq1SGZEWGZS9cKPEQ1EVuIkSXBmmaNnrchndQoKBYz0pqv4o7PVIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8sO7xbEwOJf+wzVxc2qB+B130UMqaBmSnQWzxWpJhMs=;
	b=rqUWDzo3CanuwEi9GBC8HkfRkKc5Ptc3memGOp7c6oSpGOXM3fgzWx2PK9vPw2pa1LPk
	 mv8k+Ksx8f/ga9q5hdeK9LWqjKZtRJ/5yAQtp0DvhJk2cVIM/zWN3XTWAs9iTW3SPSlLj
	 nvgODYtHoDsXlFJRo5iGoUymw8zGcNjF1Z7noBbdR2NDW3lllnvERH09AFMJ+02es0Xh3
	 zv7upA9F30A4RXQjE8JQBBuStRptEwajXOSPDf95HumabfxoU3tn5Q/+SaM72ziskyDBx
	 RWfGUn6u1Q79plFyRKTLj/O7K+/jwLkw4REfUa4msad7TVu3zjzMY6k0XhS8ZVDgbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=t09dmnCU;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B7A606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=t09dmnCU
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1096159f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898754; x=1797503554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8sO7xbEwOJf+wzVxc2qB+B130UMqaBmSnQWzxWpJhMs=;
        b=t09dmnCUjqN/2iSzLCmXY8Nvr4izyZtj+0Gnb0ui67MDPcFSpDvYtP6EFJqlDHHvTO
         tRD9/ux0giF2eeQMmiCnu02HNQ+jSpo88UShvTQGmzx0efMcjrmIAA4XzQx2i63qh9Nq
         aXtjbuH7VunCzFi3d57qCOKrzm3aia1yjtRaQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898754; x=1797503554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8sO7xbEwOJf+wzVxc2qB+B130UMqaBmSnQWzxWpJhMs=;
        b=S7TyJuO0kaGty7wtj+1i6z/3EybfkSPm1OzEjxIhKwLeLpPFbOo8wb06insnCxwgh8
         X1FP4sxpqPiqqBpMSBcP7hNVE1GEllq3qjjD1+Ou52e4Pb4hqBzJ6E5TCwS5yr7Zp+fN
         3w4Kcx0fllLIsCHpdRIdppLe6CH3fVeIR7QSUNEfNqT1wwgSHTPqNIMsPG7gIMoF7tHn
         nbOygDFdnRS3FXgwssTea6Wh09F+76swFGa/odj9DJCTblMhsolowvh8e5yUqa08r+k8
         C3WysFLnesmMg+prHfOn+Ia2i7KLr8Mpk0XrO8ZKliv8gzLue3NTOz+/oYz1GJyf9yCs
         aGEw==
X-Gm-Message-State: AB4q+uH1y56VJqMk9saidFjkqTYnQrZH4Zs9KDMa8V95Z5Tq4/2rXfVc
	NH7AciEiva36cIlWM7w7itvF/7825IPEUNGfZeK9l+WbahVuu7QpPVSRNXc6LfevhvZMBrx+Wgf
	+xPr3QU0=
X-Gm-Gg: AZFdTZcuv6TQ22sLtgHEAJPGU5unH3Pea2/kygx32o/X3AaJt9lS+u03P8b8kAB5X4B
	iBKT/aitVXSUUAVY2E/o6G+4G610iKlFGNPkfUAEekLO6zKhsE8EIg+K369ftMTp22YiAdd1/uf
	qruvs5LOqv0AiMfU76WIG2liL+jRYR7e8ShmX84jtHpEs4EqVtj5tV3hBBVv+nR51rjzkDhtmcH
	Qq/1D8YZ5Li5pnGxb0GUSeqAXjt+mCtq10s9ut1rjUrScWOz7TbCnVEgojliFTXqdcbHJ0X8Q2D
	duaJIoeeUrlliNxkMQckbfGmUhSM0e8ms+sA5cfwqszGdiqGZQAv781uLrQlyOWmE1os8DS3yLF
	GLIVT5X6QtF4dkSnBrVSA7BGZGkLubBCdK1agOZTLkGlAdHYcQEJOwjEKvxIFGerajzblLyASQX
	jJxbZXw2U6buNx6VGkXgt+3M3h1DH1VbDFXHADhMZDbrKql2tj1ssHCZhw2gA8h7YIPcwA7EeZ8
	Axk8ElW72GHsboIJEGNM8FJiAB3tYKqEL8SEuyiDNrpCXv4s7Sma39MhDvGOviuNVstGCTJ6jQi
	OLZf+2ehlJlnu+bB+Z6eXj1fcF32ZpnctdbI+T/TIwLxa0zxGpA=
X-Received: by 2002:a05:6000:230b:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4e04b4a363dmr8486503f8f.15.1796898753727;
        Thu, 10 Dec 2026 02:32:33 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:33 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 01/10] avrcp: Fix not checking browsing PDU parameter length
Date: Thu, 10 Dec 2026 11:32:15 +0100
Message-ID: <20261210103224.491173-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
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

The parameter length of a browsing PDU is not checked against the
number of bytes received, so a handler takes the parameters missing
from a short PDU from whatever the buffer held before.

To reproduce, send to the target a GetFolderItems with a parameter
length of 10 but no parameters. It is answered from the zeroed buffer
as a request for the media players 0 to 0:

  btmon: AVRCP: GetFolderItems: len 0x000a
  handle_browsing_pdu() AVRCP Browsing PDU 0x71, len 0x000A
  avrcp_handle_get_folder_items() scope 0x00 start_item 0x00000000
      end_item 0x00000000
  btmon: AVRCP: GetFolderItems: len 0x002c
  btmon: Status: 0x04 (Success)
  btmon: NumOfItems: 0x0001 (1)
  btmon: Name: Player A

Reject a PDU whose parameter length does not match, as the control
channel does since commit e2b0f0d8d63e ("avrcp: Fix not checking if
params_len match number of received bytes").

Fixes: 731aec9cae63 ("AVRCP: Add handler for browsing PDUs")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 8e60ca670..20cd6e203 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -2173,9 +2173,20 @@ static size_t handle_browsing_pdu(struct avctp *conn,
 	const struct browsing_pdu_handler *handler;
 	struct avrcp_browsing_header *pdu = (void *) operands;
 
+	if (operand_count < AVRCP_BROWSING_HEADER_LENGTH)
+		return avrcp_browsing_general_reject(operands);
+
 	DBG("AVRCP Browsing PDU 0x%02X, len 0x%04X", pdu->pdu_id,
 						be16_to_cpu(pdu->param_len));
 
+	if (be16_to_cpu(pdu->param_len) !=
+			operand_count - AVRCP_BROWSING_HEADER_LENGTH) {
+		DBG("AVRCP Browsing PDU parameters length don't match");
+		pdu->params[0] = AVRCP_STATUS_INVALID_PARAM;
+		pdu->param_len = cpu_to_be16(1);
+		return AVRCP_BROWSING_HEADER_LENGTH + 1;
+	}
+
 	for (handler = browsing_handlers; handler->pdu_id; handler++) {
 		if (handler->pdu_id == pdu->pdu_id)
 			goto done;
-- 
2.43.0

