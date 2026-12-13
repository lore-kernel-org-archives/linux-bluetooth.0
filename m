Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166617;
	b=aFA71/DVxSwukdRVs8NP+k9U8C5zG8ZEdqA/pOFDzUoRXGxv7GoI4Nb9aotAhX9TUsK2
	 vPQAw6s1zEEnf/T6fmqUOU3fw5ZtfG9w/ON8+FztzB2gXOapelwwjyWLp7KGRmMOVXoCa
	 EzgnS1tTxkVo1xEJMa+NbRyyqYHPDrsbel0jzXPLSXam7uRz1d2+lgDk4F+Zdnoj3U8xM
	 uq7cHpB0gTa+2nelyXBz5mXFV3pSYH6PyPOIdvFYA76alXipsG7lHyVdI3n60ydjjh7lm
	 9arKbsy9Devnu2+Tt4VYDs/QwR31mPXgaVb9dTxMt1v+Kh15HtM5J8iHlxQglt5C7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uJU9xGBgWgN3TXZn1SeUPjTXESRibtqDoQo/VkWO6KI=;
	b=JXvqdxAYPTAf3klrezVIIPQ1L+8leVsqgheix/cpJ924R6Mm1fJGunWTVS4QqEohUBaC
	 0L84PdReRgc4nUOe8pC/UXLMJWZXqGqBEwehw631ha74Ivg3tNZNBajQaqImiI8KJnmgk
	 gLj8aPtR1iwnRhgRyea8mM06hHUqBKCSPCRKeSRXtddbqSiCzWU6cWQnpChsPcLgUHk3u
	 pbNLEuerK7yNFcb1bGcQ7BmOl3to1Mrz5SNDjdBLXr+MaWKBscIXdu8HTc7iqSWBRdIiC
	 pCPOVQ2FpY/SUr3AIteLYkQKm4mA1PEM6G4pQYS1DsYe1vkvTCk1EVhJ68A3gnvjV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=maclean.co.za;
	spf=none smtp.mailfrom=maclean.co.za;
	dkim=pass header.d=maclean-co-za.20260707.gappssmtp.com header.i=@maclean-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S5GBx55X;
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF1A606A327
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 12:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF1A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=maclean.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=maclean.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maclean-co-za.20260707.gappssmtp.com header.i=@maclean-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S5GBx55X
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4e359ab6325so564579f8f.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 04:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=maclean-co-za.20260707.gappssmtp.com; s=20260707; t=1797166615; x=1797771415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJU9xGBgWgN3TXZn1SeUPjTXESRibtqDoQo/VkWO6KI=;
        b=S5GBx55XSipNyhCoZtpMMfw8GfcmklAdW+Ut0u94R2cXS/dwW4uEtGCmVm9mKBDU8L
         ZqX2jDyQh/DzQO8Z+GQ1tvLm232nfH3YLW3AqSX0ecdFSyx0X1Jz6UKR3nIu6TPttp3c
         SujHhdvvsFmZBm4cA/HzJdtpqw5xwnOTdFpO4GlJD90MqJ2o5WvqqfnqqfATyklM+mcB
         90iR5qfsQNuCpD7wVY2JYvl3jMYt4+QRpOJBdUrKbIfbakEWE0qz1kRClJR3znlfUPP2
         z8pZsOYD5YRfMOkg+htxfwbNQBAUbNCtBI9hB6ub4f0HV+rYC0Sijj2LagMDZ6zq3KPJ
         HoQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166615; x=1797771415;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJU9xGBgWgN3TXZn1SeUPjTXESRibtqDoQo/VkWO6KI=;
        b=RfJlHVjCXAyyboieERADWmDwUILINFfRepTNZZcwG7s3sypbDXwpuzFpwcx7lpTydS
         RdkT2gveGQwC/zzbPvOj3rzr6ARTCsiNhPKT4VkqlFvbjgPn8VZXW28CVGgItuDOjt6Q
         3nGAhTJtOIAAx+Fu/Nbdg9VDKVPFU+1OhYPXKq2J/Yu8BC1awt/K4NZNppX6dUqdNd/Z
         Kk1YJlJ9Yq2bQFX03uvwRO92tqAFJdE/WzcO3kzP38YemTgLrMaj+LpmEqFyTyqxeuV6
         U92iOqUQGiV1nTfnhhdHs4DThmvAQHV+T26trzfiynpPuoGU2rtMGP6+9gkj9PSymdCt
         CVJw==
X-Gm-Message-State: APuU4Z+KFvjjH76Y3fE2p0bx9DC6htQinPQo9yFW8pJM90x9utpXztxf
	owEJcwOiZemBbw5BGOzJ+y+lctWPpgPa2RE9IDGOcNFwZyozskVbnjNrChfIvHV+jzUuOibTAZ7
	1Bei8PHTbnRis
X-Gm-Gg: AZFdTZdVoBMG8BBV9Zr5/Do2berbiH6C1ZL8cfFGlGmw0qq+Fk4EylsDMUvx5FQorcX
	6NgPrsgtOKDFnQJuMjfrKSBeZwlg+ILRCQ0NeDrPe6ITUjDRP7yhKXn1d+xGnuKTc0PkIPA5MP6
	wRLX+lFRnhb5ijs4gjh6NiMBuA0mwKaOuqu6e4hJap6F6ilCmJx2uguRgLFwqCPnLcsyKyjzbZx
	saDj1mKxzP7un+A24mUZ+ki9mPm7Ks8EOH/+uh3PA32Q2agPQ8Vsl8tJHCjjBQ35alWPZSPomvn
	ZTmppzzwOSyn8LVqRstEreQRYknBddwXjdro3CR0qBxXg5ekFCyVGsnWiVL1gz1WxokJS8TTeZi
	+5vpvyp+BBv7ZeVF1vQq5r0Mn4F2np2P8Okqj9IGzWDUrbxEqC2ylt6tYw81jYltvIYjVRruvJG
	03x35y09uumezFJK4hvyJ72s2QGnRlah9SEGBLOUqbE9vFEleYyylOfMKdZOFJ08Egi4NcOPudt
	GGWQOck1O9k1z37IdJSzKgUbtMIkyy52GimthZKCxn5p4W6s8reLzfVuiMpI9vKc3i1GzOTvkUx
	LeNSlx+uFffASE1fqg9SYvTK4fhyW3a9NK308ybX3+lCOx5dHH0iURwZGZ3HWw==
X-Received: by 2002:a05:600c:8b72:b0:4bc:8888:bee6 with SMTP id 5b1f17b1804b1-4bc88d50bb9mr28291315e9.30.1797166615308;
        Sun, 13 Dec 2026 04:56:55 -0800 (PST)
Received: from tmp.F0wy5Pnp1S ([187.13.132.50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm150070015e9.14.2026.12.13.04.56.54
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:56:54 -0800 (PST)
From: Kyle Maclean <kyle@maclean.co.za>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] client: Report waiting for bluetoothd
Date: Sun, 13 Dec 2026 12:56:49 +0000
Message-ID: <20261213125649.4cfa909029d2@maclean.co.za>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A non-interactive command such as "bluetoothctl show" waits silently
while bluetoothd is not running, for example when bluetooth.service's
ConditionPathIsDirectory=/sys/class/bluetooth is unmet. With an
explicit --timeout the wait ends with status 1 and no diagnostic.

If the D-Bus name is still absent after one second, print the existing
waiting message once on stderr; a normal start connects sooner and
prints nothing new. If startup times out, report that the daemon did
not become ready, and drop a waiting message still pending. Restrict
both diagnostics to non-interactive commands to keep the interactive
prompt behaviour.

Fixes: 0985a5943a29 ("shared/shell: Add non-interactive mode")
Fixes: ae6dab107606 ("client: Respect --timeout when bluetoothd isn't running")
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Codex:gpt-6.2-sol
---
Tested on 736384fcdc45 in an offline Ubuntu 26.04 container, the
release BlueZ's CI image is built on, with packages from Ubuntu's
2026-12-02 snapshot:
  base image: ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd
  CI image's Dockerfile: https://github.com/bluez/ci-image/blob/main/Dockerfile

Both trees build with the defaults, and bluetoothctl also with the
configure option --enable-maintainer-mode, without warnings; make check
passes 42/42 on each. checkpatch.pl (Linux v7.3, with the tree's
.checkpatch.conf) reports only that it cannot look up the Fixes commits
without a git tree.

On a private system bus, both trees exit with the same status in each
of these cases, and the patch only adds lines on stderr:
- nothing owns org.bluez: "bluetoothctl --timeout 3 show" exits 1 and
  gains the waiting line, then the timeout line;
  "bluetoothctl --timeout 1 show" gains only the timeout line; plain
  "bluetoothctl show" is still waiting after 2 seconds and gains the
  waiting line;
- the name appears after 1.6 seconds: "bluetoothctl --timeout 5 list"
  exits 0 and gains the waiting line;
- the name is there at once but GetManagedObjects is answered after
  9 seconds: "bluetoothctl --timeout 3 list" exits 1 and gains only
  the timeout line;
- a stand-in answers at once with no controller: "bluetoothctl show",
  and "bluetoothctl --timeout 3 show" running its full three seconds,
  print the same as before and nothing on stderr;
- the interactive prompt on a pseudo-terminal, with nothing owning
  org.bluez, run with and without --timeout: the same terminal output
  on both trees.

Not run: the CI's functional tests (they need a VM image), and its
smatch, scan-build and gitlint, which the container lacks; no real
bluetoothd or controller was used.

 client/main.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/client/main.c b/client/main.c
index 1131c2ae3..8f1964c45 100644
--- a/client/main.c
+++ b/client/main.c
@@ -51,6 +51,7 @@
 #define PROMPT_OFF	"Waiting to connect to bluetoothd..."
 
 static DBusConnection *dbus_conn;
+static unsigned int wait_notice_id;
 
 static GDBusProxy *agent_manager;
 static char *auto_register_agent = NULL;
@@ -111,8 +112,18 @@ static void setup_standard_input(void)
 	bt_shell_attach(fileno(stdin));
 }
 
+static void cancel_wait_notice(void)
+{
+	if (!wait_notice_id)
+		return;
+
+	timeout_remove(wait_notice_id);
+	wait_notice_id = 0;
+}
+
 static void connect_handler(DBusConnection *connection, void *user_data)
 {
+	cancel_wait_notice();
 	bt_shell_set_prompt(PROMPT_ON, COLOR_BLUE);
 }
 
@@ -4202,10 +4213,23 @@ static void client_ready(GDBusClient *client, void *user_data)
 
 static bool timeout_quit(void *user_data)
 {
+	cancel_wait_notice();
+
+	if (bt_shell_get_env("NON_INTERACTIVE"))
+		fprintf(stderr,
+			"Timed out waiting for bluetoothd to be ready\n");
+
 	mainloop_exit_failure();
 	return true;
 }
 
+static bool wait_notice(void *user_data)
+{
+	wait_notice_id = 0;
+	fprintf(stderr, "%s\n", PROMPT_OFF);
+	return false;
+}
+
 int main(int argc, char *argv[])
 {
 	GDBusClient *client;
@@ -4276,6 +4300,10 @@ int main(int argc, char *argv[])
 	if (timeout > 0)
 		timeout_id = timeout_add(timeout * 1000, timeout_quit, NULL,
 						NULL);
+
+	if (bt_shell_get_env("NON_INTERACTIVE"))
+		wait_notice_id = timeout_add(1000, wait_notice, NULL, NULL);
+
 	g_dbus_client_set_ready_watch(client, client_ready, &timeout_id);
 	status = bt_shell_run();
 
