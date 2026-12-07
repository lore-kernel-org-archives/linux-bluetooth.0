Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652832;
	b=TExref+X3/cr+AbuQ01tWBL8f9IvcPyHX1hk0GlvCoU+gP7lK/wa/VNlA5o5TFZiK+yG
	 0H11KKowYbJ35uH4R3+QAsrXjTNEhR+6DEP5pDyKC+FFpsqNrUnMJTrrFpRcKDfevxvTU
	 c4brrqnveGFsOR8zFDV1faW7MgXCU3oeFYdA3ze1wygx1sUl+nexLICPKYPIsvjhLn0DY
	 +rEJNhywC67UVycynU+duOb5y6/CTvZgWTC2HaOQTEJnOEEVmNhz+4jY9rk1uhdCuXJay
	 lJ7tKcGRpUM0gUCrieCaxae86/gifj6mZxVolB6MkqlnsNs5AIJdejOzXOZiMYVopdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
	b=5HpucleDJp+b4zear+V7hP3FsvvtSO3gr0WPqVGA0dr92VYSYTsir5A6y2XtGQUM/d9K
	 Rj4Z2uOmMEoOk1iT66M6yK42mCTj0WNxY5SWuCvFUcUkD8FbEsfUPSwhxNobBg3LGE6AR
	 ebxNe4HfWS7TXKxMB4knHQoaLYeRjMHCqWIJVmukbUxDQRbXYW3g4132O7JrcfxyH6xAx
	 +F1aPyofDwtGsBmFxUPDZkpMG9RW0jyfW3SX/k5PqqaHKZ1K0Q7kmNu2+Ot6DP7fZPs6h
	 cpQWMGCRNffEc8g+zT/fWL3qur3FYNhOPNNEViRMrqG05sg4tH227y+29jr2Xy308Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTE6YkCR;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B7C606A324
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B7C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTE6YkCR
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a8eed31158so332767f8f.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652830; x=1797257630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=aTE6YkCRvPPAG7viyzzocwCdt3Subk1G4mQe2cn7WjFuAIaAa+yvMFsOeww3I6ooSh
         d7lfb3ho1/GkzHiuwPSucRdjuyKSBamyYIXgpr07Wg+5+sTaDGFpreh9qiIHP82IBjmA
         KkCOX3Ls9Ox9MiDEb/ZDcxcHIjj7+BMQHqDabpWq8xqFLNG93nm7peXiSKkyFUYGyCBz
         w5ia9mr3mP8w8n6tBROPnp95ingAgbu7qJnMu7VGeg4txOHnq9j2/WfY1rcDISOSVomz
         0bo7u1ZiMp+LjrshHFc2vqsCxWOtz48INGNgOwZxwKZVriLceItz7rIGERiu2JX9MqIm
         RlJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652830; x=1797257630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=tS1r/sxnHIL/cLUlt9FxgKO2FapNkIKuntlXyBpjvLuQjY+WECWZSe2i0gdn4bOiTa
         YC7GGi3T21doyTO2rGEiuStMBZUdxoW1GyQAGqIM0clsWEBNgGDs4ZMj5uWfIj7VztxC
         ZbpL5jxB/aaUo0JLnSLfLn2T1P4geRJLmRY+0Fv2elrM0t/+gLel3wDqFdsFGJPGQ/cl
         oRGMjhBbwPrDLn5mndtrrW3c/NqicrMwrtUYvUtdGEAkPQvX9+rU+hzB58bkmD1dJfJB
         Yzild5RO53ieSodKuAeYHBpuOKMMmJBJO1OJIb5WlXOczHJkv5OP4/jKqpGy+GXUZZD5
         rv6A==
X-Gm-Message-State: APuU4Z8fQnTi3t+uGOmBjK5fCAYjT4mrqh9kbXJghGeArWZMDcoP5WBf
	UyjlffI8ZMalWeZ3MHRKl8gYLwW0dH+w/LZ3G1Si9znsehOqjHym7ZxLG7faHWbg
X-Gm-Gg: AZFdTZe+U8VMJXTDQ5sad8GOtsB504HD/WQGp7OrNki0zketnYS7KRr7ODfPzE0c7Ml
	hDMWkx/K2qHz6lwJniApRdYHSik2bpmIMAsjWMtjelYS7JlFm7lylfUzv0Cg9Csd/PRYjzMhx8/
	Q54qBOMdaCH+0kAVRB0X8wzq2mE60opZSzUvdyml2+fkiaKJV+NaZLLt1lS8GBDE8D6XGN3qVOn
	SvY4uGDCf6LlzzSw0/VXW/LhhdhHqQCJaRulvQYy6NN/+oXebGGuN/dmBR2QRfWHEgnNEC7kvoU
	C5jU0egxFOqHgTANXzgqd/c0h8RldDoF3Fw0PENUuE28WcGU1rVlte0hfM8DvkK7z9ySdtLO8o1
	MCUnmh2zqy0TzvTtLCUUyCIinzXZODuH27rDDy2KnupgUD+cGGAxvkrtgslQZlNR3lyXH7fjHqb
	AhyxhdLDu1U4iwY9C0x756rtnnWAQPaXmsruonWtbQ0y+YrYWKKJJvwjT+yGQDmv9+RuepMgqpm
	4h6/ymflXlU5rjxHiLEVFRAU39C7tG484yngKTBRIgYpWLgvIskgheCFfzsG8wvTuNgr++NWxXT
	YLB5TGQayWE6bsYpRI+h2XXEY9qaH3TfG6acM7rClkzrpCJXkQ==
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr170328615e9.1.1796652830007;
        Mon, 07 Dec 2026 06:13:50 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:49 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 05/12] client/mgmt: Refuse negative values in byte arrays
Date: Mon,  7 Dec 2026 15:13:24 +0100
Message-ID: <20261207141331.389383-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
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

str2bytearray() checks the upper limit of an octet only, so a negative
value is stored as its low eight bits: hci-cmd sends 0xff for -1 and
0x00 for -256, without an error.

Refuse values below 0 like those above 255.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index bdf1bbfec..fa5abec9e 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2413,7 +2413,8 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 		}
 
 		v = strtol(entry, &endptr, 0);
-		if (!endptr || *endptr != '\0' || v > UINT8_MAX) {
+		if (!endptr || *endptr != '\0' || v < 0 ||
+							v > UINT8_MAX) {
 			bt_shell_printf("Invalid value at index %ld\n", i);
 			return NULL;
 		}
-- 
2.47.3

